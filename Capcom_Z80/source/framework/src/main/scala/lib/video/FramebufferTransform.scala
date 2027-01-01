package lib.video

import chisel3._
import chisel3.util._

/** Changes orientation only between output frames. Input must already be synchronized. */
class FrameRotationLatch extends Module {
  val io = IO(new Bundle {
    val requested = Input(UInt(2.W))
    val requestedCropNarrow = Input(Bool())
    val boundary = Input(Bool())
    val active = Output(UInt(2.W))
    val activeCropNarrow = Output(Bool())
  })
  val active = RegInit(0.U(2.W))
  val activeCropNarrow = RegInit(false.B)
  when (io.boundary) {
    active := io.requested
    activeCropNarrow := io.requestedCropNarrow
  }
  io.active := active
  io.activeCropNarrow := activeCropNarrow
}

/** Read-address transform for an existing row-major framebuffer. No image storage.
  * Quarter turns can exclude the core's horizontal centring pad before fitting.
  * 0/180 preserve integer scaling; quarter turns use a rational fit.
  */
class FramebufferTransform(
  width: Int, height: Int, screenWidth: Int, screenHeight: Int,
  offsetX: Int = 0, delayX: Int = 0, delayY: Int = 0,
  xBits: Int = 10, yBits: Int = 10,
) extends Module {
  require(width > 0 && height > 0 && screenWidth > 0 && screenHeight > 0)
  require(screenWidth.toLong * 256 > screenHeight.toLong * height)
  require(screenWidth.toLong * width > screenHeight.toLong * height)
  val io = IO(new Bundle {
    val x = Input(UInt(xBits.W))
    val y = Input(UInt(yBits.W))
    val rotation = Input(UInt(2.W))
    val quarterCropNarrow = Input(Bool())
    val address = Output(UInt(log2Ceil(width * height).W))
    val inBounds = Output(Bool())
  })

  def translate(value: UInt, origin: Int): UInt =
    if (origin >= 0) value - origin.U else value + (-origin).U

  def inRange(value: UInt, start: Int, count: Int): Bool =
    (if (start > 0) value >= start.U else true.B) && value < (start + count).U

  val quarter = io.rotation(0)
  val normalScale = (screenWidth / width).min(screenHeight / height).max(1)
  val normalWidth = width * normalScale
  val normalHeight = height * normalScale
  val normalX = (screenWidth - normalWidth) / 2 + offsetX
  val normalY = (screenHeight - normalHeight) / 2

  // For supported Game Bub panels the quarter-turn fit is height-limited.
  // The active source width is 256 when the core has centred a narrow game,
  // otherwise it is the full 360-pixel frame (including wide-game crop).
  val portraitWidthNarrow = height * screenHeight / 256
  val portraitWidthWide = height * screenHeight / width
  val portraitXNarrow = (screenWidth - portraitWidthNarrow) / 2 + offsetX
  val portraitXWide = (screenWidth - portraitWidthWide) / 2 + offsetX
  val portraitY = 0

  val lookX = Wire(UInt(xBits.W))
  val lookY = Wire(UInt(yBits.W))
  lookX := io.x + delayX.U
  lookY := io.y + delayY.U

  val nx = translate(lookX, normalX) / normalScale.U
  val ny = translate(lookY, normalY) / normalScale.U

  def rescale(value: UInt, source: Int, output: Int): UInt = {
    val common = BigInt(source).gcd(BigInt(output)).toInt
    (value * (source / common).U) / (output / common).U
  }

  val qxNarrow = rescale(translate(lookX, portraitXNarrow), height, portraitWidthNarrow)
  val qxWide = rescale(translate(lookX, portraitXWide), height, portraitWidthWide)
  val qyNarrow = rescale(translate(lookY, portraitY), 256, screenHeight)
  val qyWide = rescale(translate(lookY, portraitY), width, screenHeight)
  val qx = Mux(io.quarterCropNarrow, qxNarrow, qxWide)
  val qy = Mux(io.quarterCropNarrow, qyNarrow, qyWide)
  val cropLeft = Mux(io.quarterCropNarrow, 52.U, 0.U)
  val activeWidth = Mux(io.quarterCropNarrow, 256.U, width.U)

  val sx = Wire(UInt(log2Ceil(width).W))
  val sy = Wire(UInt(log2Ceil(height).W))
  sx := nx
  sy := ny
  switch (io.rotation) {
    is (1.U) {
      sx := cropLeft + qy
      sy := (height - 1).U - qx
    }
    is (2.U) {
      sx := (width - 1).U - nx
      sy := (height - 1).U - ny
    }
    is (3.U) {
      sx := cropLeft + (activeWidth - 1.U) - qy
      sy := qx
    }
  }
  io.address := sy * width.U + sx

  val quarterInBoundsNarrow =
    inRange(io.x, portraitXNarrow, portraitWidthNarrow) &&
    inRange(io.y, portraitY, screenHeight)
  val quarterInBoundsWide =
    inRange(io.x, portraitXWide, portraitWidthWide) &&
    inRange(io.y, portraitY, screenHeight)
  io.inBounds := Mux(quarter,
    Mux(io.quarterCropNarrow, quarterInBoundsNarrow, quarterInBoundsWide),
    inRange(io.x, normalX, normalWidth) && inRange(io.y, normalY, normalHeight))
}
