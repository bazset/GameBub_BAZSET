import chisel3._
import net.gamebub.framework.Core
import net.gamebub.framework.interface._

class CapcomZ80Core extends Module with Core {
    val vcoHz = 1_200_000_000
    val framePeriod = 384.0 * 262.0 * 8.0 / 48_000_000.0
    val (displayClockMin, _) = ClocksV0.getClockDisplayHz(framePeriod)
    val displayDivider = (vcoHz.toDouble / displayClockMin).floor.toInt - 1

    val io = IO(new Bundle {
        val clocks = new ClocksV0(clockSystemHz = 48_000_000, clockDisplayHz = vcoHz / displayDivider, clockSpiHz = 200_000_000)
        val video = new VideoV0(videoWidth = 360, videoHeight = 224, colorDepthR = 5, colorDepthG = 5, colorDepthB = 5, framePeriod = framePeriod)
        val audio = new AudioV0()
        val host = new HostV0()
        val input = new InputBasicV0()
        val sdram = new SdramV0()
        val videoTransform = new VideoTransformV0()
    })

    bindExtModule("capcomz80_gb", io, Map("DISPLAY_DIVIDER" -> displayDivider))
}
