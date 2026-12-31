import SwiftUI

private enum Palette {
    static let background = Color(red: 0.055, green: 0.080, blue: 0.116)
    static let panel = Color(red: 0.114, green: 0.153, blue: 0.200)
    static let elevated = Color(red: 0.160, green: 0.200, blue: 0.259)
    static let muted = Color(red: 0.49, green: 0.54, blue: 0.62)
    static let blue = Color(red: 0.24, green: 0.62, blue: 0.98)
    static let green = Color(red: 0.23, green: 0.75, blue: 0.49)
}

@main
struct TonkeeperMockApp: App {
    var body: some Scene {
        WindowGroup { WalletRoot() }
    }
}

struct WalletRoot: View {
    @State private var tab = 0
    @State private var route = ""
    @State private var walletName = "Резервный"
    @State private var balance = "$25 793,61"
    @State private var gramAmount = "24 458"
    @State private var gramValue = "$16 930,79"
    @State private var usdtAmount = "8 870"
    @State private var usdtValue = "$8 862,82"
    @State private var recipient = ""
    @State private var transferAmount = ""
    @State private var browserAddress = ""
    @State private var connectedApps = false
    @State private var tradeCategory = "Токены"
    @State private var marketFalling = false
    @State private var activeWallet = 0
    @State private var selectedNetwork = "Все"
    @State private var swapFrom = "GRAM"
    @State private var swapTo = "USD₮"
    @State private var swapDigits = ""
    @State private var selectedSetting = ""
    @State private var swapPickingFrom = true

    var body: some View {
        ZStack {
            Palette.background.ignoresSafeArea()
            VStack(spacing: 0) {
                if route.isEmpty {
                    Group {
                        if tab == 0 { walletScreen }
                        if tab == 1 { tradeScreen }
                        if tab == 2 { browserScreen }
                    }
                    bottomBar
                } else {
                    routedScreen
                }
            }
        }
        .foregroundColor(.white)
    }

    private var walletScreen: some View {
        ScrollView {
            VStack(spacing: 0) {
                HStack {
                    iconButton("qrcode.viewfinder", "Сканер", "scan")
                    Spacer()
                    Button(action: { route = "wallets" }) {
                        HStack(spacing: 8) {
                            Text("₽").font(.system(size: 16, weight: .bold)).frame(width: 24, height: 24).background(.white).foregroundColor(Palette.panel).clipShape(Circle())
                            Text(activeWallet == 0 ? "Кошелёк" : activeWallet == 1 ? "uwuwu.ton" : activeWallet == 2 ? "Кошелёк 2" : walletName).font(.system(size: 17, weight: .semibold))
                            Text("⌄").font(.title3).foregroundColor(Palette.muted)
                        }
                        .padding(.horizontal, 14).padding(.vertical, 10)
                        .background(Palette.elevated).clipShape(Capsule())
                    }
                    Spacer()
                    iconButton("clock", "История", "history")
                    iconButton("gearshape", "Настройки", "settings")
                }
                .padding(.top, 8)

                VStack(spacing: 8) {
                    HStack(alignment: .center, spacing: 6) {
                        Text(activeWallet == 0 ? "591,84 ₽" : activeWallet == 1 ? "2 716 691,93 ₽" : activeWallet == 2 ? "5,19 ₽" : balance).font(.system(size: 43, weight: .medium)).minimumScaleFactor(0.7).lineLimit(1)
                        Text("ϟ").font(.title2).foregroundColor(Palette.blue)
                    }
                    Text("UQBQ..._nR4  W5").font(.system(size: 14)).foregroundColor(Palette.muted)
                }
                .padding(.top, 30)

                HStack(spacing: 8) {
                    actionButton("↑", "Отправить", "sendOptions")
                    actionButton("↓", "Пополнить", "receiveOptions")
                    actionButton("⇅", "Обменять", "swap")
                    actionButton("↗", "Застейкать", "stake")
                }
                .padding(.top, 24)

                if activeWallet == 0 {
                    Button(action: { route = "stake" }) {
                        HStack {
                            Text("◉").foregroundColor(.orange)
                            Text("Resistance").font(.system(size: 16, weight: .semibold))
                            Spacer()
                            Text("53 Ω").foregroundColor(.orange)
                            Text("›").foregroundColor(Palette.muted)
                        }
                        .padding(18).background(Palette.panel).cornerRadius(16)
                    }
                    .padding(.top, 29)
                }

                HStack {
                    Button(action: { route = "crypto" }) {
                        HStack(spacing: 6) { Text("Крипто"); Text("›").foregroundColor(Palette.muted) }
                            .font(.system(size: 18, weight: .semibold))
                    }
                    Spacer()
                    Button("Управлять") { route = "manage" }.font(.system(size: 14)).foregroundColor(Palette.muted)
                    Button("☷") { route = "manage" }.font(.title2).foregroundColor(Palette.muted)
                }
                .padding(.top, 34)

                VStack(spacing: 0) {
                    assetRow(symbol: "◆", color: Palette.blue, name: "GRAM", badge: "12,6% APY", price: activeWallet == 0 ? "57,25 ₽  +2,40 %" : "$0,69  +1,64 %", amount: activeWallet == 0 ? "9,17" : gramAmount, value: activeWallet == 0 ? "525,59 ₽" : gramValue, destination: "gram")
                    Divider().overlay(Palette.elevated).padding(.leading, 76)
                    assetRow(symbol: "₮", color: Color(red: 0.0, green: 0.58, blue: 0.57), name: "USD₮", badge: "TON", price: activeWallet == 0 ? "82,76 ₽  +0,97 %" : "$1,00", amount: activeWallet == 0 ? "0,8" : usdtAmount, value: activeWallet == 0 ? "66,24 ₽" : usdtValue, destination: "usdt")
                    if activeWallet == 0 {
                        Divider().overlay(Palette.elevated).padding(.leading, 76)
                        assetRow(symbol: "▽", color: .red, name: "TRX", badge: "✓", price: "23,73 ₽  +1,52 %", amount: "0,000007", value: "0,000166 ₽", destination: "crypto")
                    }
                }
                .background(Palette.panel).cornerRadius(17)
                .padding(.top, 13)

                if activeWallet == 0 {
                    HStack { Text("Фьючерсы ›").font(.system(size: 18, weight: .semibold)); Spacer() }.padding(.top, 26)
                    HStack(spacing: 10) {
                        marketTile("₿", "BTC", "+5,61%", .orange)
                        marketTile("◇", "ETH", "+5,51%", .purple)
                        marketTile("Z", "ZEC", "+11,62%", .yellow)
                    }.padding(.top, 10)
                }

                HStack {
                    Text("Коллекции").font(.system(size: 18, weight: .semibold))
                    Text("›").foregroundColor(Palette.muted)
                    Spacer()
                }
                .padding(.top, 31)
                Button(action: { route = "collectible" }) {
                    VStack(alignment: .leading, spacing: 5) {
                        Text("✈").font(.system(size: 35)).frame(width: 65, height: 65).background(.white).foregroundColor(Palette.blue).cornerRadius(14).padding(.bottom, 30)
                        Text("@jowuz").font(.system(size: 16, weight: .semibold))
                        Text("Telegram Username").font(.system(size: 13)).foregroundColor(Palette.muted)
                    }
                    .frame(width: 132, alignment: .leading)
                    .padding(15)
                    .background(Palette.panel).cornerRadius(16)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.top, 15)
                Spacer(minLength: 16)
            }
            .padding(.horizontal, 16)
        }
    }

    private var bottomBar: some View {
        HStack {
            tabButton("wallet.pass", "Кошелёк", 0)
            tabButton("chart.line.uptrend.xyaxis", "Трейдинг", 1)
            tabButton("safari", "Браузер", 2)
        }
        .padding(.horizontal, 12).padding(.vertical, 8)
        .background(Palette.elevated.opacity(0.94)).clipShape(Capsule())
        .padding(.horizontal, 24).padding(.bottom, 6)
    }

    private var routedScreen: some View {
        VStack(spacing: 0) {
            HStack {
                if route == "settings" || route == "editData" {
                    Button("‹") { route = route == "editData" ? "settings" : "" }.font(.system(size: 34)).frame(width: 42, alignment: .leading)
                } else if route == "wallets" {
                    Button("Изменить") { route = "editData" }.font(.system(size: 14)).frame(width: 74, alignment: .leading)
                } else { Text(" ").frame(width: 42) }
                Spacer()
                Text(screenTitle).font(.system(size: 20, weight: .semibold))
                Spacer()
                if route == "settings" || route == "editData" { Text(" ").frame(width: 42) }
                else { Button("×") { route = "" }.font(.system(size: 32)).frame(width: 42) }
            }
            .padding(.horizontal, 18).padding(.top, 8).padding(.bottom, 18)
            if route == "swap" { swapContent }
            else { ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    if route == "settings" { settingsContent }
                    else if route == "editData" { editDataContent }
                    else if route == "settingDetail" { Text(selectedSetting).font(.title2).foregroundColor(Palette.muted) }
                    else if route == "sendOptions" { sendOptionsContent }
                    else if route == "send" { sendContent }
                    else if route == "receiveOptions" { receiveOptionsContent }
                    else if route == "receive" { receiveContent }
                    else if route == "history" { historyContent }
                    else if route == "gram" || route == "usdt" { assetContent }
                    else if route == "stake" { stakeContent }
                    else if route == "collectible" { collectionContent }
                    else if route == "wallets" { walletsContent }
                    else if route == "assetPicker" { assetPickerContent }
                    else if route == "buy" { Text("Способы покупки").font(.title2) }
                    else if route == "manage" || route == "crypto" { manageContent }
                    else if route == "confirm" { confirmationContent }
                    else if route == "scan" { scannerContent }
                    else { Text("Экран готов к настройке").foregroundColor(Palette.muted) }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 20)
            } }
        }
    }

    private var screenTitle: String {
        switch route {
        case "settings": return "Настройки"
        case "editData": return "Изменить кошелёк"
        case "settingDetail": return selectedSetting
        case "send": return "Отправить"
        case "sendOptions": return ""
        case "receive": return "Адрес получения"
        case "receiveOptions": return ""
        case "swap": return "Обмен"
        case "history": return "История"
        case "gram": return "GRAM"
        case "usdt": return "USD₮"
        case "stake": return "Стейкинг"
        case "collectible": return "Коллекция"
        case "wallets": return "Список кошельков"
        case "assetPicker": return "Выберите актив"
        case "manage": return "Управлять"
        case "crypto": return "Крипто"
        case "confirm": return "Подтверждение"
        case "scan": return "Сканер"
        default: return "Кошелёк"
        }
    }

    private var settingsContent: some View {
        VStack(spacing: 16) {
            Button(action: { route = "editData" }) {
                HStack(spacing: 14) {
                    Text("₽").font(.title2).frame(width: 46, height: 46).background(Palette.elevated).clipShape(Circle())
                    VStack(alignment: .leading, spacing: 4) {
                        Text(activeWallet == 0 ? "Кошелёк   W5" : walletName).font(.system(size: 17, weight: .semibold))
                        Text("Изменить имя и цвет").foregroundColor(Palette.muted)
                    }
                    Spacer(); Text("›").foregroundColor(Palette.muted)
                }.padding(16).background(Palette.panel).cornerRadius(20)
            }
            VStack(spacing: 0) {
                settingsRow("Секретная фраза", "🔑")
                settingsRow("Уведомления", "▣")
                settingsRow("Валюта", "RUB")
                settingsRow("Батарейка", "▣")
                settingsRow("Подключённые приложения", "▦")
            }.background(Palette.panel).cornerRadius(20)
            VStack(spacing: 0) {
                settingsRow("Безопасность", "▢")
                settingsRow("Тема", "Deep Blue")
                settingsRow("Иконка приложения", "Стандартная")
                settingsRow("Поиск", "DuckDuckGo")
                settingsRow("Язык", "Русский")
            }.background(Palette.panel).cornerRadius(20)
            VStack(spacing: 0) { settingsRow("FAQ", "?") }
                .background(Palette.panel).cornerRadius(20)
        }
    }

    private var editDataContent: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("Данные макета").font(.title2).bold()
            Text("Изменения отображаются на главном экране и хранятся только в этой сессии.")
                .foregroundColor(Palette.muted)
            field("Название кошелька", text: $walletName)
            field("Общий баланс", text: $balance)
            field("GRAM — количество", text: $gramAmount)
            field("GRAM — стоимость", text: $gramValue)
            field("USD₮ — количество", text: $usdtAmount)
            field("USD₮ — стоимость", text: $usdtValue)
            Button("Готово") { route = "" }.buttonStyle(.borderedProminent)
        }
    }

    private var sendContent: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Кому отправить?").font(.title).bold()
            field("Адрес или имя получателя", text: $recipient)
            field("Сумма", text: $transferAmount)
            Text("Доступно: \(usdtAmount) USD₮").foregroundColor(Palette.muted)
            Button("Продолжить") { route = "confirm" }
                .buttonStyle(.borderedProminent)
                .disabled(recipient.isEmpty || transferAmount.isEmpty)
        }
    }

    private var sendOptionsContent: some View {
        VStack(spacing: 16) {
            Text("Выберите вариант\nвывода криптой").font(.system(size: 26, weight: .semibold)).multilineTextAlignment(.center).frame(maxWidth: .infinity).padding(.vertical, 30)
            optionRow("↑", "Отправить токены", "В другой кошелёк TON/TRON", "send", Palette.blue)
            optionRow("₮", "Обменивайте USDT на другие стейблкоины", "Получайте USDT и USDC в разных сетях", "swap", Color(red: 0.0, green: 0.58, blue: 0.57))
        }
    }

    private var receiveOptionsContent: some View {
        VStack(spacing: 14) {
            Text("Выберите вариант\nпополнения криптой").font(.system(size: 26, weight: .semibold)).multilineTextAlignment(.center).frame(maxWidth: .infinity).padding(.top, 25)
            Text("Способы покупки для  🇷🇺 RUB").foregroundColor(Palette.muted).padding(.bottom, 20)
            optionRow("▦", "Получить токены", "Из другого кошелька", "receive", Palette.blue)
            optionRow("●", "Купить через Apple Pay", "Или картой, P2P и другими способами", "buy", .white)
            optionRow("◆", "Купить GRAM за криптовалюту", "Конвертируйте из BTC, ETH и других", "swap", Palette.blue)
            optionRow("₮", "Перевести стейблкоин", "Отправьте USDT из другой сети напрямую на этот кошелёк", "receive", Color(red: 0.0, green: 0.58, blue: 0.57))
        }
    }

    private var receiveContent: some View {
        VStack(spacing: 16) {
            Text("Один адрес на сеть").foregroundColor(Palette.muted).frame(maxWidth: .infinity).padding(.top, -14)
            VStack(spacing: 0) {
                addressRow("TON", "UQBQ..._nR4", "▽", Palette.blue)
                Rectangle().fill(Palette.elevated).frame(height: 1).padding(.leading, 70)
                addressRow("TRON", "TUTQ...7ERQ", "▽", .red)
            }.background(Palette.panel).cornerRadius(20)
        }
    }

    private var confirmationContent: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("Проверьте данные").font(.title).bold()
            Text("Получатель: \(recipient.isEmpty ? "не указан" : recipient)")
            Text("Сумма: \(transferAmount.isEmpty ? "не указана" : transferAmount)")
            Text("Подтверждение в макете не создаёт операцию в сети.")
                .foregroundColor(Palette.muted)
            Button("Вернуться в кошелёк") { route = "" }
                .buttonStyle(.borderedProminent)
        }
    }

    private var scannerContent: some View {
        VStack(alignment: .center, spacing: 18) {
            Text("▣").font(.system(size: 90)).frame(maxWidth: .infinity).padding(.top, 70)
            Text("Сканирование QR").font(.title2).bold()
            Text("Для этого экрана нужен отдельный дизайн и разрешение камеры в нативной сборке.")
                .multilineTextAlignment(.center).foregroundColor(Palette.muted)
        }
    }

    private var swapContent: some View {
        VStack(spacing: 0) {
            HStack {
                VStack(alignment: .leading, spacing: 10) {
                    Text("Вы отправляете").foregroundColor(Palette.muted)
                    Text(swapDigits.isEmpty ? "0" : swapDigits).font(.system(size: 38)).foregroundColor(swapDigits.isEmpty ? Palette.muted : .white)
                    Text("0,00 ₽ ↓↑").foregroundColor(Palette.muted)
                }
                Spacer()
                Button(action: { swapPickingFrom = true; route = "assetPicker" }) { Text("◆  \(swapFrom)  ⌃").font(.system(size: 17, weight: .semibold)).padding(12).background(Palette.elevated).clipShape(Capsule()) }
            }
            .padding(18).frame(height: 126).background(Palette.panel).cornerRadius(22)
            Button(action: { let old = swapFrom; swapFrom = swapTo; swapTo = old }) {
                Text("⇅").font(.title2).frame(width: 46, height: 46).background(Palette.elevated).clipShape(Circle())
            }.padding(.vertical, -12)
            HStack {
                VStack(alignment: .leading, spacing: 10) {
                    Text("Вы получите").foregroundColor(Palette.muted)
                    Text("0").font(.system(size: 38)).foregroundColor(Palette.muted)
                    Text("0,00 ₽").foregroundColor(Palette.muted)
                }
                Spacer()
                Button(action: { swapPickingFrom = false; route = "assetPicker" }) { Text("₮  \(swapTo)  ⌃").font(.system(size: 17, weight: .semibold)).padding(12).background(Palette.elevated).clipShape(Capsule()) }
            }
            .padding(18).frame(height: 126).background(Palette.panel).cornerRadius(22)
            Spacer(minLength: 10)
            HStack(spacing: 8) {
                ForEach(["25%", "50%", "75%", "МАКС"], id: \.self) { part in
                    Button(part) { swapDigits = part == "МАКС" ? "9,17" : part == "25%" ? "2,29" : part == "50%" ? "4,58" : "6,88" }
                        .font(.system(size: 16, weight: .semibold)).frame(maxWidth: .infinity).padding(.vertical, 10).background(Palette.panel).clipShape(Capsule())
                }
            }
            .padding(.bottom, 10)
            ForEach(["123", "456", "789", ",0⌫"], id: \.self) { row in
                HStack(spacing: 8) {
                    ForEach(Array(row).map(String.init), id: \.self) { key in
                        Button(key) {
                            if key == "⌫" { if !swapDigits.isEmpty { swapDigits.removeLast() } }
                            else { swapDigits += key }
                        }
                        .font(.system(size: 27, weight: .medium))
                        .frame(maxWidth: .infinity).frame(height: 48)
                        .background(Palette.panel).cornerRadius(14)
                    }
                }.padding(.bottom, 8)
            }
            Button(swapDigits.isEmpty ? "Введите сумму" : "Продолжить") { route = "confirm" }
                .disabled(swapDigits.isEmpty)
                .font(.system(size: 18, weight: .semibold)).frame(maxWidth: .infinity).padding(17)
                .background(Palette.elevated).clipShape(Capsule()).padding(.top, 8)
        }
        .padding(.horizontal, 16)
    }

    private var historyContent: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("История операций").font(.title2).bold()
            Text("Операций пока нет").foregroundColor(Palette.muted).padding(.top, 30)
        }
    }

    private var assetContent: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text(route == "gram" ? gramAmount : usdtAmount).font(.system(size: 40, weight: .semibold))
            Text(route == "gram" ? gramValue : usdtValue).font(.title3).foregroundColor(Palette.muted)
            HStack {
                    actionButton("↑", "Отправить", "sendOptions")
                    actionButton("↓", "Пополнить", "receiveOptions")
                actionButton("⇅", "Обменять", "swap")
            }
            .padding(.vertical, 20)
            Text("История операций").font(.title2).bold()
            Text("Операций пока нет").foregroundColor(Palette.muted)
        }
    }

    private var stakeContent: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("Стейкинг").font(.title).bold()
            Text("GRAM · 12,6% APY").font(.title2).foregroundColor(Palette.green)
            Text("Расчёт доходности показан для макета.").foregroundColor(Palette.muted)
            Button("Подробнее") { route = "gram" }.buttonStyle(.borderedProminent)
        }
    }

    private var collectionContent: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("✈").font(.system(size: 70)).frame(maxWidth: .infinity).padding(.vertical, 70).background(Palette.panel).cornerRadius(20)
            Text("@jowuz").font(.title).bold()
            Text("Telegram Username").foregroundColor(Palette.muted)
        }
    }

    private var walletsContent: some View {
        VStack(spacing: 10) {
            walletChoice("₽", "Кошелёк", "592,37 ₽ · Адрес W5", 0, "TON")
            walletChoice("▣", "uwuwu.ton", "2 716 691,93 ₽", 1, "ПРОСМОТР")
            walletChoice("▣", "Кошелёк 2", "5,19 ₽", 2, "MULTICHAIN")
            walletChoice("₽", walletName, balance, 3, "W5")
            Button("Добавить кошелёк") { route = "editData" }
                .padding(14).background(Palette.elevated).clipShape(Capsule()).padding(.top, 16)
        }
    }

    private var assetPickerContent: some View {
        VStack(spacing: 14) {
            searchField("Поиск по тикеру или названию", text: $browserAddress)
            HStack(spacing: 6) {
                ForEach(["Все", "TON", "TRON"], id: \.self) { network in
                    Button(network) { selectedNetwork = network }
                        .padding(.horizontal, 12).padding(.vertical, 8)
                        .background(selectedNetwork == network ? Palette.elevated : Palette.panel).clipShape(Capsule())
                }
                Spacer()
            }
            VStack(spacing: 0) {
                if selectedNetwork != "TRON" {
                    assetPickerRow("◆", "GRAM", "9,17 GRAM · 525,59 ₽", Palette.blue)
                    assetPickerRow("₮", "USD₮", "0,8 USD₮ · 66,24 ₽", Color(red: 0.0, green: 0.58, blue: 0.57))
                    assetPickerRow("◉", "Join @tor_otc", "777 · 0,00 ₽", .purple)
                }
                if selectedNetwork != "TON" {
                    assetPickerRow("▽", "TRX", "0,000007 TRX · < 0,01 ₽", .red)
                    assetPickerRow("₮", "USDT", "0 USDT · 0,00 ₽", Color(red: 0.0, green: 0.58, blue: 0.57))
                }
            }.background(Palette.panel).cornerRadius(20)
        }
    }

    private var manageContent: some View {
        VStack(alignment: .leading, spacing: 12) {
            Button(action: { route = "gram" }) { Text("◆  GRAM").frame(maxWidth: .infinity, alignment: .leading).padding(20).background(Palette.panel).cornerRadius(14) }
            Button(action: { route = "usdt" }) { Text("₮  USD₮").frame(maxWidth: .infinity, alignment: .leading).padding(20).background(Palette.panel).cornerRadius(14) }
            Button(action: { route = "settings" }) { Text("⚙  Изменить данные").frame(maxWidth: .infinity, alignment: .leading).padding(20).background(Palette.panel).cornerRadius(14) }
        }
    }

    private var tradeScreen: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                searchField("Поиск по тикеру или названию", text: $browserAddress).padding(.top, 14)
                Button(action: { route = "stake" }) {
                    HStack { Text("◉").foregroundColor(.orange); Text("Resistance"); Spacer(); Text("53 Ω").foregroundColor(.orange); Text("›").foregroundColor(Palette.muted) }
                        .padding(16).background(Palette.panel).cornerRadius(16)
                }
                HStack(spacing: 18) {
                    ForEach(["Токены", "Фьючерсы", "Акции", "ETF"], id: \.self) { item in
                        Button(action: { tradeCategory = item }) {
                            VStack(spacing: 6) {
                                Text(item == "Токены" ? "●" : item == "Фьючерсы" ? "∞" : item == "Акции" ? "↗" : "◕")
                                    .font(.system(size: 26)).foregroundColor(Palette.blue).frame(width: 62, height: 62).background(tradeCategory == item ? Palette.elevated : Palette.panel).cornerRadius(17)
                                Text(item).font(.system(size: 12))
                            }
                        }
                    }
                }
                marketGrid("Популярные фьючерсы ›", ["BTC", "ETH", "ZEC", "US100", "SOL", "NVDA", "XAU", "HYPE"], ["₿", "◇", "Z", "US", "≋", "N", "Au", "H"], ["+5,63%", "+5,58%", "+11,73%", "−0,95%", "+3,05%", "−2,77%", "−0,77%", "+3,05%"])
                marketGrid("Самые торгуемые ›", ["UTYA", "CHERRY", "REDO", "Yoda", "MAJOR", "GROYP", "CATI", "ATF"], ["🐥", "🍒", "◉", "🐸", "◆", "🐸", "◉", "ATF"], ["+8,02%", "+35,83%", "+12,47%", "−15%", "+8,36%", "+13,3%", "−2,87%", "−2,31%"])
                marketGrid("Рынок США и металлы", ["TSLAx", "NVDAx", "GOOGLx", "COINx", "AAPLx", "XAUtO", "AMZNx", "SPYx"], ["T", "N", "G", "C", "●", "Au", "a", "S"], ["+1,04%", "−2,45%", "−0,72%", "+1,06%", "−1,43%", "−0,55%", "−0,65%", "−0,77%"])
                marketGrid("Основные токены", ["GRAM", "cbBTC", "WETH", "STON", "STORM", "XAUtO", "EVAA", "TAC"], ["◆", "₿", "◇", "▱", "ϟ", "Au", "≋", "◉"], ["+1,34%", "+5,76%", "+5,35%", "−0,96%", "+6,7%", "−0,55%", "−2,61%", "−1,33%"])
                HStack {
                    Text("Динамика дня ›").font(.system(size: 18, weight: .semibold))
                    Spacer()
                    Button(marketFalling ? "Лидеры падения" : "Лидеры роста") { marketFalling.toggle() }.foregroundColor(Palette.blue)
                }
                marketGrid("", marketFalling ? ["Yoda", "TONNEL", "LOOT", "Mittens"] : ["DUCK", "LAMBO", "CHERRY", "GRM"], marketFalling ? ["🐸", "◉", "L", "●"] : ["🐥", "🐱", "🍒", "▽"], marketFalling ? ["−15%", "−11,86%", "−9,83%", "−8,2%"] : ["+102,42%", "+91,31%", "+35,83%", "+15,82%"])
            }
            .padding(.horizontal, 16)
        }
    }

    private var browserScreen: some View {
        VStack(spacing: 0) {
            HStack(spacing: 8) {
                Button("Витрина") { connectedApps = false }.padding(9).background(connectedApps ? Palette.background : Palette.panel).clipShape(Capsule())
                Button("Подключённые") { connectedApps = true }
                Spacer()
            }.padding(.horizontal, 16).padding(.top, 14)
            if connectedApps {
                Text("Подключённых приложений пока нет").foregroundColor(Palette.muted).padding(.top, 70)
                Spacer()
            } else {
                ScrollView {
                    VStack(alignment: .leading, spacing: 23) {
                        HStack {
                            VStack(alignment: .leading, spacing: 13) {
                                Text("Internet\nfor Travel").font(.system(size: 29, weight: .bold))
                                Spacer()
                                Text("TonMobile").font(.system(size: 17, weight: .semibold))
                                Text("Доступ по всему миру").font(.system(size: 13))
                            }
                            Spacer(); Text("◉").font(.system(size: 100)).opacity(0.7)
                        }.padding(18).frame(height: 175).background(Palette.blue).cornerRadius(24)
                        HStack { Text("▱").font(.title); VStack(alignment: .leading) { Text("Tokenstore"); Text("Подарочные карты с G...").foregroundColor(Palette.muted).lineLimit(1) }; Spacer(); Text("Открыть").font(.system(size: 12)).lineLimit(1).padding(9).background(Palette.elevated).clipShape(Capsule()) }
                            .padding(14).background(Palette.panel).cornerRadius(16)
                        browserGrid(["Tokenstore", "Ton VPN", "TonMobile", "Polymarket"], ["▱", "▽", "▥", "⬡"])
                        HStack { Text("Все").padding(8).background(Palette.elevated).clipShape(Capsule()); Text("🔷 TON").padding(8).background(Palette.panel).clipShape(Capsule()); Text("🔻 TRON").padding(8).background(Palette.panel).clipShape(Capsule()); Spacer() }
                        Text("DeFi").font(.system(size: 18, weight: .semibold))
                        browserGrid(["STON.fi", "Storm Trade", "swap.coffee", "Upscale", "Polymarket", "Polyfox", "Houdini", "xStocks Points"], ["⬡", "ϟ", "▱", "▮", "⬡", "◉", "▣", "✕"])
                        Text("Обменники").font(.system(size: 18, weight: .semibold))
                        browserGrid(["Mercuryo", "SimpleSwap", "Coindrop"], ["✦", "∽", "CD"])
                        Text("NFT").font(.system(size: 18, weight: .semibold))
                        browserGrid(["Getgems", "Marketapp", "Split", "Chunk"], ["✦", "▣", "╱", "▱"])
                        Text("Утилиты").font(.system(size: 18, weight: .semibold))
                        browserGrid(["Ton VPN", "Tonviewer", "Outline VPN", "Play Wallet"], ["▽", "◇", "◐", "〽"])
                    }.padding(.horizontal, 16)
                }
            }
            searchField("Поиск приложения или адрес", text: $browserAddress)
                .padding(.horizontal, 65).padding(.vertical, 8)
        }
    }

    private func settingsRow(_ title: String, _ detail: String) -> some View {
        Button(action: { selectedSetting = title; route = "settingDetail" }) {
            HStack {
                Text(title).font(.system(size: 16, weight: .medium))
                Spacer()
                Text(detail).foregroundColor(Palette.blue)
            }
            .padding(.horizontal, 16).frame(height: 55)
        }
    }

    private func searchField(_ placeholder: String, text: Binding<String>) -> some View {
        ZStack(alignment: .leading) {
            TextField("", text: text)
                .foregroundColor(.white).padding(15)
                .background(Palette.panel).clipShape(Capsule())
            if text.wrappedValue.isEmpty {
                HStack(spacing: 9) {
                    Text("⌕").font(.title2)
                    Text(placeholder).font(.system(size: 14)).lineLimit(1).minimumScaleFactor(0.7)
                }
                .foregroundColor(Palette.muted).padding(.leading, 15).allowsHitTesting(false)
            }
        }
    }

    private func optionRow(_ icon: String, _ title: String, _ subtitle: String, _ destination: String, _ color: Color) -> some View {
        Button(action: { route = destination }) {
            HStack(spacing: 15) {
                Text(icon).font(.system(size: 25, weight: .bold)).foregroundColor(.white)
                    .frame(width: 48, height: 48).background(color).clipShape(Circle())
                VStack(alignment: .leading, spacing: 5) {
                    Text(title).font(.system(size: 17, weight: .medium)).multilineTextAlignment(.leading)
                    Text(subtitle).font(.system(size: 14)).foregroundColor(Palette.muted).multilineTextAlignment(.leading)
                }
                Spacer(minLength: 0)
                Text("›").foregroundColor(Palette.muted)
            }
            .padding(16).frame(maxWidth: .infinity, alignment: .leading)
            .background(Palette.panel).cornerRadius(20)
        }
    }

    private func addressRow(_ name: String, _ address: String, _ icon: String, _ color: Color) -> some View {
        HStack(spacing: 14) {
            Text(icon).font(.title2).frame(width: 48, height: 48).background(color).clipShape(Circle())
            VStack(alignment: .leading, spacing: 5) {
                Text(name).font(.system(size: 18, weight: .medium))
                Text(address).foregroundColor(Palette.muted)
            }
            Spacer()
            Button("▦") { selectedSetting = name + " · " + address; route = "settingDetail" }.font(.title2)
            Button("▢") { selectedSetting = address; route = "settingDetail" }.font(.title2)
        }
        .padding(16)
    }

    private func walletChoice(_ icon: String, _ name: String, _ subtitle: String, _ index: Int, _ badge: String) -> some View {
        Button(action: { activeWallet = index; route = ""; tab = 0 }) {
            HStack(spacing: 14) {
                Text(icon).font(.title2).frame(width: 46, height: 46).background(Palette.elevated).clipShape(Circle())
                VStack(alignment: .leading, spacing: 5) {
                    HStack { Text(name).font(.system(size: 17, weight: .semibold)); Text(badge).font(.system(size: 11)).foregroundColor(Palette.muted).padding(5).background(Palette.elevated).cornerRadius(5) }
                    Text(subtitle).font(.system(size: 14)).foregroundColor(Palette.muted)
                }
                Spacer()
                if activeWallet == index { Text("✓").font(.title2).foregroundColor(Palette.blue) }
            }
            .padding(16).background(Palette.panel).cornerRadius(20)
        }
    }

    private func assetPickerRow(_ icon: String, _ name: String, _ subtitle: String, _ color: Color) -> some View {
        Button(action: { if swapPickingFrom { swapFrom = name } else { swapTo = name }; route = "swap" }) {
            HStack(spacing: 15) {
                Text(icon).font(.title2).frame(width: 44, height: 44).background(color).clipShape(Circle())
                VStack(alignment: .leading, spacing: 5) {
                    Text(name).font(.system(size: 17, weight: .medium))
                    Text(subtitle).font(.system(size: 14)).foregroundColor(Palette.muted)
                }
                Spacer()
            }.padding(16)
        }
    }

    private func marketTile(_ symbol: String, _ name: String, _ change: String, _ color: Color) -> some View {
        Button(action: { selectedSetting = name; route = "settingDetail" }) {
            VStack(spacing: 5) {
                Text(symbol).font(.system(size: 25, weight: .bold)).frame(width: 48, height: 48).background(color).clipShape(Circle())
                Text(name).font(.system(size: 12)).lineLimit(1).minimumScaleFactor(0.7)
                Text(change).font(.system(size: 11)).foregroundColor(change.hasPrefix("−") ? .red : Palette.green)
            }.frame(maxWidth: .infinity)
        }
    }

    private func marketGrid(_ title: String, _ names: [String], _ symbols: [String], _ changes: [String]) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            if !title.isEmpty { Text(title).font(.system(size: 18, weight: .semibold)) }
            VStack(spacing: 20) {
                ForEach(0..<((names.count + 3) / 4), id: \.self) { row in
                    HStack(spacing: 3) {
                        ForEach(0..<4, id: \.self) { col in
                            let index = row * 4 + col
                            if index < names.count {
                                marketTile(symbols[index], names[index], changes[index], [Palette.blue, .purple, .orange, Palette.elevated][col])
                            } else { Spacer().frame(maxWidth: .infinity) }
                        }
                    }
                }
            }
            .padding(15).background(Palette.panel).cornerRadius(22)
        }
    }

    private func browserGrid(_ names: [String], _ symbols: [String]) -> some View {
        VStack(spacing: 18) {
            ForEach(0..<((names.count + 3) / 4), id: \.self) { row in
                HStack(spacing: 4) {
                    ForEach(0..<4, id: \.self) { col in
                        let index = row * 4 + col
                        if index < names.count {
                            Button(action: { selectedSetting = names[index]; route = "settingDetail" }) {
                                VStack(spacing: 7) {
                                    Text(symbols[index]).font(.system(size: 31, weight: .bold)).frame(width: 58, height: 58)
                                        .background([Palette.blue, .purple, Palette.elevated, Color(red: 0.0, green: 0.65, blue: 0.6)][col]).cornerRadius(18)
                                    Text(names[index]).font(.system(size: 11)).foregroundColor(Palette.muted).lineLimit(1).minimumScaleFactor(0.6)
                                }.frame(maxWidth: .infinity)
                            }
                        } else { Spacer().frame(maxWidth: .infinity) }
                    }
                }
            }
        }
    }

    private func field(_ title: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title).font(.caption).foregroundColor(Palette.muted)
            TextField(title, text: text)
                .foregroundColor(.white).padding(13).background(Palette.panel).cornerRadius(12)
        }
    }

    private func iconButton(_ symbol: String, _ label: String, _ destination: String) -> some View {
        Button(action: { route = destination }) {
            Image(systemName: symbol)
                .font(.system(size: 19, weight: .medium))
                .frame(width: 44, height: 44)
        }
        .accessibilityLabel(label)
    }

    private func actionButton(_ symbol: String, _ label: String, _ destination: String) -> some View {
        Button(action: { route = destination }) {
            VStack(spacing: 8) {
                Text(symbol).font(.system(size: 30, weight: .light)).frame(width: 48, height: 48).background(Palette.panel).clipShape(Circle())
                Text(label).font(.system(size: 13)).foregroundColor(Palette.muted).lineLimit(1).minimumScaleFactor(0.75)
            }
            .frame(maxWidth: .infinity)
        }
    }

    private func assetRow(symbol: String, color: Color, name: String, badge: String, price: String, amount: String, value: String, destination: String) -> some View {
        Button(action: { route = destination }) {
            HStack(spacing: 12) {
                Text(symbol).font(.system(size: 28, weight: .bold)).frame(width: 48, height: 48).background(color).clipShape(Circle())
                VStack(alignment: .leading, spacing: 5) {
                    HStack(spacing: 6) {
                        Text(name).font(.system(size: 18, weight: .semibold))
                        Text(badge).font(.system(size: 10, weight: .bold)).foregroundColor(badge == "TON" ? Palette.muted : Palette.green).padding(5).background(Palette.elevated).cornerRadius(4)
                    }
                    Text(price).font(.system(size: 14)).foregroundColor(Palette.muted)
                }
                Spacer(minLength: 4)
                VStack(alignment: .trailing, spacing: 5) {
                    Text(amount).font(.system(size: 18, weight: .medium))
                    Text(value).font(.system(size: 14)).foregroundColor(Palette.muted)
                }
            }
            .padding(.horizontal, 16).padding(.vertical, 14)
        }
    }

    private func tabButton(_ symbol: String, _ label: String, _ index: Int) -> some View {
        Button(action: { tab = index }) {
            VStack(spacing: 4) {
                Image(systemName: symbol).font(.system(size: 19, weight: .medium))
                Text(label).font(.system(size: 12, weight: .medium))
            }
            .frame(maxWidth: .infinity, minHeight: 44)
            .foregroundColor(tab == index ? Palette.blue : Palette.muted)
        }
    }
}
