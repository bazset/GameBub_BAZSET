import chisel3._
import net.gamebub.framework.Core
import net.gamebub.framework.interface._

class WilliamsCore extends Module with Core {
    val vcoHz = 1_200_000_000
    val framePeriod = 384.0 * 260.0 / 6_000_000.0   // Williams raster, about 60.1 Hz
    val (displayClockMin, _) = ClocksV0.getClockDisplayHz(framePeriod)
    val displayDivider = (vcoHz.toDouble / displayClockMin).floor.toInt

    val io = IO(new Bundle {
        val clocks = new ClocksV0(
            clockSystemHz = 48_000_000,
            clockDisplayHz = vcoHz / displayDivider,
            clockSpiHz = 200_000_000,
        )
        val video = new VideoV0(
            videoWidth = 316,
            videoHeight = 240,
            colorDepthR = 3,
            colorDepthG = 3,
            colorDepthB = 3,
            framePeriod = framePeriod,
        )
        val audio = new AudioV0()
        val host = new HostV0()
        val input = new InputBasicV0()
        val sram = new SramV0()
        val videoTransform = new VideoTransformV0()
    })

    bindExtModule("williams_gb", io, Map(
        "DISPLAY_DIVIDER" -> displayDivider,
    ))
}
