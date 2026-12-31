import chisel3._
import net.gamebub.framework.Core
import net.gamebub.framework.interface._

class ScrambleCore extends Module with Core {
    val vcoHz = 1_200_000_000
    val framePeriod = 384.0 * 264.0 / 6_144_000.0   // Williams raster, about 60.1 Hz
    val (displayClockMin, _) = ClocksV0.getClockDisplayHz(framePeriod)
    val displayDivider = (vcoHz.toDouble / displayClockMin).floor.toInt - 1

    val io = IO(new Bundle {
        val clocks = new ClocksV0(
            clockSystemHz = 24_552_430,
            clockDisplayHz = vcoHz / displayDivider,
            clockSpiHz = 200_000_000,
        )
        val video = new VideoV0(
            videoWidth = 256,
            videoHeight = 224,
            colorDepthR = 4,
            colorDepthG = 4,
            colorDepthB = 4,
            framePeriod = framePeriod,
        )
        val audio = new AudioV0()
        val host = new HostV0()
        val input = new InputBasicV0()
        val videoTransform = new VideoTransformV0()
    })

    bindExtModule("scramble_gb", io, Map(
        "DISPLAY_DIVIDER" -> displayDivider,
    ))
}
