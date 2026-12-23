import SwiftUI
import YaoManagerApp

/// 摇管理 iOS App 入口。
/// 业务界面与数据层都在本地 Swift Package `YaoManager`（模块 `YaoManagerApp`）里，
/// 这里只负责挂载根视图；最低支持 iOS 15。
@main
struct YaoManagerEntryApp: App {
    var body: some Scene {
        WindowGroup {
            RootTabView()
        }
    }
}
