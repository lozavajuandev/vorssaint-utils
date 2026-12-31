// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

struct BatteryMenuBarStrings {
    let display: String
    let iconAndPercentage: String
    let percentageAndIcon: String
    let iconOnly: String
    let percentageOnly: String
    let standard: String
    let exact: String
    let vertical: String
    let ring: String
    let colored: String
    /// Takes the name of the option that joins charge and temperature.
    let combinedFormat: String

    func title(_ style: BatteryMenuBarStyle) -> String {
        switch style {
        case .regular: return iconAndPercentage
        case .percentFirst: return percentageAndIcon
        case .iconOnly: return iconOnly
        case .percentOnly: return percentageOnly
        }
    }

    func title(_ icon: BatteryMenuBarIcon) -> String {
        switch icon {
        case .standard: return standard
        case .exact: return exact
        case .vertical: return vertical
        case .ring: return ring
        }
    }

    static func localized(_ language: AppLanguage) -> BatteryMenuBarStrings {
        switch language {
        case .enUS:
            return .init(display: "Battery display",
                         iconAndPercentage: "Icon and percentage", percentageAndIcon: "Percentage and icon",
                         iconOnly: "Icon only", percentageOnly: "Percentage only",
                         standard: "Standard", exact: "Exact level", vertical: "Vertical", ring: "Ring",
                         colored: "Color by charge",
                         combinedFormat: "Turn off “%@” to use these options.")
        case .nl:
            return .init(display: "Batterijweergave",
                         iconAndPercentage: "Symbool en percentage", percentageAndIcon: "Percentage en symbool",
                         iconOnly: "Alleen symbool", percentageOnly: "Alleen percentage",
                         standard: "Standaard", exact: "Exact niveau", vertical: "Verticaal", ring: "Ring",
                         colored: "Kleur volgens lading",
                         combinedFormat: "Schakel ‘%@’ uit om deze opties te gebruiken.")
        case .ptBR:
            return .init(display: "Exibição da bateria",
                         iconAndPercentage: "Ícone e porcentagem", percentageAndIcon: "Porcentagem e ícone",
                         iconOnly: "Só o ícone", percentageOnly: "Só a porcentagem",
                         standard: "Padrão", exact: "Nível exato", vertical: "Vertical", ring: "Anel",
                         colored: "Cor conforme a carga",
                         combinedFormat: "Desative “%@” para usar estas opções.")
        case .tr:
            return .init(display: "Pil görünümü",
                         iconAndPercentage: "Simge ve yüzde", percentageAndIcon: "Yüzde ve simge",
                         iconOnly: "Yalnızca simge", percentageOnly: "Yalnızca yüzde",
                         standard: "Standart", exact: "Kesin seviye", vertical: "Dikey", ring: "Halka",
                         colored: "Şarja göre renk",
                         combinedFormat: "Bu seçenekleri kullanmak için “%@” ayarını kapatın.")
        case .ru:
            return .init(display: "Отображение батареи",
                         iconAndPercentage: "Значок и проценты", percentageAndIcon: "Проценты и значок",
                         iconOnly: "Только значок", percentageOnly: "Только проценты",
                         standard: "Стандартный", exact: "Точный уровень", vertical: "Вертикальный", ring: "Кольцо",
                         colored: "Цвет по уровню заряда",
                         combinedFormat: "Выключите «%@», чтобы использовать эти параметры.")
        case .es:
            return .init(display: "Visualización de la batería",
                         iconAndPercentage: "Icono y porcentaje", percentageAndIcon: "Porcentaje e icono",
                         iconOnly: "Solo el icono", percentageOnly: "Solo el porcentaje",
                         standard: "Estándar", exact: "Nivel exacto", vertical: "Vertical", ring: "Anillo",
                         colored: "Color según la carga",
                         combinedFormat: "Desactiva “%@” para usar estas opciones.")
        case .ca:
            return .init(display: "Visualització de la bateria",
                         iconAndPercentage: "Icona i percentatge", percentageAndIcon: "Percentatge i icona",
                         iconOnly: "Només la icona", percentageOnly: "Només el percentatge",
                         standard: "Estàndard", exact: "Nivell exacte", vertical: "Vertical", ring: "Anell",
                         colored: "Color segons la càrrega",
                         combinedFormat: "Desactiva “%@” per fer servir aquestes opcions.")
        case .sk:
            return .init(display: "Zobrazenie batérie",
                         iconAndPercentage: "Ikona a percentá", percentageAndIcon: "Percentá a ikona",
                         iconOnly: "Len ikona", percentageOnly: "Len percentá",
                         standard: "Štandardná", exact: "Presná úroveň", vertical: "Zvislá", ring: "Prstenec",
                         colored: "Farba podľa nabitia",
                         combinedFormat: "Tieto možnosti použijete po vypnutí voľby „%@“.")
        case .cs:
            return .init(display: "Zobrazení baterie",
                         iconAndPercentage: "Ikona a procenta", percentageAndIcon: "Procenta a ikona",
                         iconOnly: "Jen ikona", percentageOnly: "Jen procenta",
                         standard: "Standardní", exact: "Přesná úroveň", vertical: "Svislá", ring: "Prstenec",
                         colored: "Barva podle nabití",
                         combinedFormat: "Tyto možnosti použijete po vypnutí volby „%@“.")
        case .de:
            return .init(display: "Batterieanzeige",
                         iconAndPercentage: "Symbol und Prozentwert", percentageAndIcon: "Prozentwert und Symbol",
                         iconOnly: "Nur Symbol", percentageOnly: "Nur Prozentwert",
                         standard: "Standard", exact: "Genauer Stand", vertical: "Vertikal", ring: "Ring",
                         colored: "Farbe nach Ladestand",
                         combinedFormat: "Schalte „%@“ aus, um diese Optionen zu nutzen.")
        case .fr:
            return .init(display: "Affichage de la batterie",
                         iconAndPercentage: "Icône et pourcentage", percentageAndIcon: "Pourcentage et icône",
                         iconOnly: "Icône seule", percentageOnly: "Pourcentage seul",
                         standard: "Standard", exact: "Niveau exact", vertical: "Verticale", ring: "Anneau",
                         colored: "Couleur selon la charge",
                         combinedFormat: "Désactivez «\u{00A0}%@\u{00A0}» pour utiliser ces options.")
        case .it:
            return .init(display: "Visualizzazione batteria",
                         iconAndPercentage: "Icona e percentuale", percentageAndIcon: "Percentuale e icona",
                         iconOnly: "Solo icona", percentageOnly: "Solo percentuale",
                         standard: "Standard", exact: "Livello esatto", vertical: "Verticale", ring: "Anello",
                         colored: "Colore in base alla carica",
                         combinedFormat: "Disattiva “%@” per usare queste opzioni.")
        case .ja:
            return .init(display: "バッテリー表示",
                         iconAndPercentage: "アイコンとパーセント", percentageAndIcon: "パーセントとアイコン",
                         iconOnly: "アイコンのみ", percentageOnly: "パーセントのみ",
                         standard: "標準", exact: "正確な残量", vertical: "縦型", ring: "リング",
                         colored: "残量に応じた色",
                         combinedFormat: "これらのオプションを使うには「%@」をオフにしてください。")
        case .ko:
            return .init(display: "배터리 표시",
                         iconAndPercentage: "아이콘과 퍼센트", percentageAndIcon: "퍼센트와 아이콘",
                         iconOnly: "아이콘만", percentageOnly: "퍼센트만",
                         standard: "표준", exact: "정확한 잔량", vertical: "세로", ring: "고리",
                         colored: "충전량에 따른 색상",
                         combinedFormat: "이 옵션을 사용하려면 ‘%@’ 옵션을 끄세요.")
        case .uk:
            return .init(display: "Відображення акумулятора",
                         iconAndPercentage: "Значок і відсотки", percentageAndIcon: "Відсотки й значок",
                         iconOnly: "Лише значок", percentageOnly: "Лише відсотки",
                         standard: "Стандартний", exact: "Точний рівень", vertical: "Вертикальний", ring: "Кільце",
                         colored: "Колір за рівнем заряду",
                         combinedFormat: "Вимкніть «%@», щоб використовувати ці параметри.")
        case .zhHans:
            return .init(display: "电池显示",
                         iconAndPercentage: "图标和百分比", percentageAndIcon: "百分比和图标",
                         iconOnly: "仅图标", percentageOnly: "仅百分比",
                         standard: "标准", exact: "精确电量", vertical: "竖向", ring: "圆环",
                         colored: "按电量显示颜色",
                         combinedFormat: "关闭“%@”即可使用这些选项。")
        case .zhTW:
            return .init(display: "電池顯示",
                         iconAndPercentage: "圖示和百分比", percentageAndIcon: "百分比和圖示",
                         iconOnly: "僅圖示", percentageOnly: "僅百分比",
                         standard: "標準", exact: "精確電量", vertical: "直向", ring: "圓環",
                         colored: "依電量顯示顏色",
                         combinedFormat: "關閉「%@」即可使用這些選項。")
        case .zhHK:
            return .init(display: "電池顯示",
                         iconAndPercentage: "圖示和百分比", percentageAndIcon: "百分比和圖示",
                         iconOnly: "僅圖示", percentageOnly: "僅百分比",
                         standard: "標準", exact: "精確電量", vertical: "直向", ring: "圓環",
                         colored: "按電量顯示顏色",
                         combinedFormat: "關閉「%@」即可使用這些選項。")
        }
    }
}
