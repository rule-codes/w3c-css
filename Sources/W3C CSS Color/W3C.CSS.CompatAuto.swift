public import W3C_CSS
import W3C_CSS_Values

extension W3C.CSS {
    @frozen public enum CompatAuto: String, Sendable, Hashable, CaseIterable {

        case button

        case checkbox

        case listbox

        case menulist

        case meter

        case progressBar = "progress-bar"

        case pushButton = "push-button"

        case radio

        case searchfield

        case sliderHorizontal = "slider-horizontal"

        case squareButton = "square-button"

        case textarea
    }
}
