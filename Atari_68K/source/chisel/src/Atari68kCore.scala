import chisel3._
import net.gamebub.framework.Core
import net.gamebub.framework.interface._

class Atari68kCore extends Module with Core {
    val vcoHz = 1_200_000_000
    val framePeriod = 456.0 * 262.0 * 6.0 / 43049327.0
    val (displayClockMin, _) = ClocksV0.getClockDisplayHz(framePeriod)
    val displayDivider = (vcoHz.toDouble / displayClockMin).floor.toInt - 1

    val io = IO(new Bundle {
        val clocks = new ClocksV0(clockSystemHz = 43049327, clockDisplayHz = vcoHz / displayDivider, clockSpiHz = 200_000_000)
        val video = new VideoV0(videoWidth = 336, videoHeight = 240, colorDepthR = 5, colorDepthG = 5, colorDepthB = 5, framePeriod = framePeriod)
        val audio = new AudioV0()
        val host = new HostV0()
        val input = new InputBasicV0()
        val sdram = new SdramV0()
        val videoTransform = new VideoTransformV0()
    })

    bindExtModule("atari68k_gb", io, Map("DISPLAY_DIVIDER" -> displayDivider))
}
