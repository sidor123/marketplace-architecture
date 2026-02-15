workspace "Marketplace Architecture" "Architecture of marketplace platform" {

    model {
        bank_system = softwareSystem "Bank System" {
            payment_app = container "Payment Application" "Обрабатывает платежи"
        }
        notifications_system = softwareSystem "Notification System" {
            notifications_app = container "Notification Application" "Отправляет уведомления"
            notifications_db = container "Notifications Database" "user_id: 'list of notifications'"
        }

        marketplace = softwareSystem "Marketplace" {
            webapp = container "Web Application" "React"
            api = container "API Gateway" "Node.js"
            auth = container "Auth Service" "Node.js" "Аутентификация и авторизация пользователей"
            catalog = container "Catalog Service" "Python" "Управление каталогом товаров"
            orders = container "Order Service" "Python" "Управление заказами"
            payments = container "Payment Service" "Python" "Обработка платежей"
            users = container "Users Service" "Python" "Управление пользователями (клиенты, продавцы)"

            users_db = container "Users Database" "PostgreSQL" "Хранит профили пользователей, роли, данные аутентификации"
            items_db = container "Items Database" "PostgreSQL" "Хранит каталог товаров, товары продавцов"
            orders_db = container "Orders Database" "PostgreSQL" "Хранит заказы и их статусы"

            rec_app = container "Recommendation Application" "Python" "Рекомендательная система для персонализации"
        }
        
        webapp -> api "HTTPS" "API calls"
        api -> auth "HTTPS" "Authenticate and authorize user"
        
        api -> users "HTTPS" "Manage user profile"
        api -> catalog "HTTPS" "Browse products, manage catalog"
        api -> orders "HTTPS" "Create/cancel orders, check status"
        api -> payments "HTTPS" "Get payment information"

        catalog -> rec_app "HTTPS" "Get personalised list of products"
        catalog -> items_db "Read/write product data"

        orders -> payments "HTTPS" "Process payment for order"
        orders -> notifications_app "HTTPS" "Send notification about order status"
        orders -> orders_db "Read/write order data"
        
        payments -> payment_app "HTTPS" "Execute bank transaction"

        rec_app -> users "HTTPS" "Request info about user preferences"

        users -> users_db "Read/write user data"
        notifications_app -> notifications_db "Store notifications"
    }

    views {
        systemContext marketplace "SystemContext" {
            include *
            autoLayout
        }
        
        container marketplace "Containers" {
            include *
            autoLayout
        }
        
        theme default
    }
}
