#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <objc/runtime.h>

static NSDictionary<NSString *, NSString *> *BerserkDict(void) {
    static NSDictionary<NSString *, NSString *> *dict = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        dict = @{
            // === Нижняя панель и главные экраны (RU) ===
            @"Главная"                       : @"⚔️ Главная",
            @"Уведомления"                   : @"🩸 Клеймо",
            @"Вы"                            : @"🗡️ Гатс",
            @"Сообщения"                     : @"ЛС (Шёпот)",
            @"Личные сообщения"              : @"Личные свитки",
            @"Друзья"                        : @"Отряд Сокола",
            @"Добавить друзей"               : @"+ В Отряд",
            @"Добавить в друзья"             : @"Добавить в Отряд",
            @"Поиск"                         : @"🔍 Поиск",
            @"Создать"                       : @"Создать ⚔️",
            @"Профиль"                       : @"Профиль воина",
            @"Редактировать профиль"         : @"Изменить профиль ⚔️",

            // === Настройки (RU) — понятно, но в стиле ===
            @"Настройки"                     : @"⚙️ Кузница",
            @"Настройки пользователя"        : @"⚙️ Настройки воина",
            @"Учётная запись"                : @"Аккаунт (Клеймо)",
            @"Аккаунт"                       : @"Аккаунт (Клеймо)",
            @"Оформление"                    : @"Оформление (Броня)",
            @"Специальные возможности"       : @"Спец. возможности",
            @"Язык"                          : @"Язык Мидланда",
            @"Голос"                         : @"Голос ⚔️",
            @"Голос и видео"                 : @"Голос и видео ⚔️",
            @"Устройства"                    : @"Устройства (Артефакты)",
            @"Подключения"                   : @"Подключения",
            @"Данные и конфиденциальность"   : @"Приватность (Тайны)",
            @"Конфиденциальность и безопасность" : @"Безопасность",
            @"Семейный центр"                : @"Отряд (Семья)",
            @"Авторизованные приложения"     : @"Приложения",
            @"Дружеские контакты"            : @"Соратники",
            @"Магазин"                       : @"Лавка Годо",
            @"Задания"                       : @"Охота (Задания)",
            @"Получить Nitro"                : @"Алый Бехелит (Nitro)",
            @"Расширенные"                   : @"Расширенные",
            @"Поддержка"                     : @"Помощь",

            // === Статусы (RU) ===
            @"В сети"                        : @"⚔️ В бою (В сети)",
            @"Не в сети"                     : @"🌑 В Затмении",
            @"Неактивен"                     : @"🔥 У костра (АФК)",
            @"Не беспокоить"                 : @"🩸 Затмение (Не бесп.)",
            @"Невидимый"                     : @"👻 В тени (Невидим)",
            @"Задать статус"                 : @"Задать статус ⚔️",
            @"Изменить статус"               : @"Изменить статус ⚔️",
            @"Установить статус"             : @"Задать статус ⚔️",

            // === Чат, каналы и действия (RU) ===
            @"Отправить"                     : @"Отправить ⚔️",
            @"Ответить"                      : @"Ответить",
            @"Переслать"                     : @"Переслать",
            @"Редактировать"                 : @"Изменить ⚔️",
            @"Изменить"                      : @"Изменить ⚔️",
            @"Удалить"                       : @"Стереть (Удал.)",
            @"Удалить сообщение"             : @"Стереть сообщение",
            @"Копировать текст"              : @"Копировать текст",
            @"Копировать ссылку"             : @"Копировать ссылку",
            @"Закрепить"                     : @"Прибить (Закреп)",
            @"Закрепить сообщение"           : @"Закрепить ⚔️",
            @"Добавить реакцию"              : @"Наложить печать",
            @"Реакции"                       : @"Печати (Реакции)",
            @"Создать ветку"                 : @"Создать ветку",
            @"Отметить непрочитанным"        : @"Не прочитано",
            @"Пожаловаться"                  : @"Пожаловаться 🩸",
            @"Пожаловаться на сообщение"     : @"Пожаловаться 🩸",
            @"Голосовые каналы"              : @"⚔️ Голосовые каналы",
            @"Текстовые каналы"              : @"📜 Текстовые каналы",
            @"Присоединиться"                : @"Войти в бой",
            @"Подключиться"                  : @"Войти в бой",
            @"Присоединиться к голосовому каналу" : @"Войти в голосовой бой",
            @"Отключиться"                   : @"Выйти из боя",
            @"Пригласить"                    : @"Призвать",
            @"Пригласить друзей"             : @"Призвать в Отряд",
            @"Участники"                     : @"Воины (Участники)",
            @"Включить звук"                 : @"Звук ВКЛ",
            @"Отключить звук"                : @"Звук ВЫКЛ",
            @"Включить микрофон"             : @"Микрофон ВКЛ",
            @"Выключить микрофон"            : @"Микрофон ВЫКЛ",

            // === Профиль и системные кнопки (RU) ===
            @"Заблокированные"               : @"Клеймёные (ЧС)",
            @"Удалить из друзей"             : @"Изгнать из Отряда",
            @"Заблокировать"                 : @"Клеймить (Блок)",
            @"Игнорировать"                  : @"Игнорировать",
            @"Написать"                      : @"Написать",
            @"Звонок"                        : @"Позвонить ⚔️",
            @"Видео"                         : @"Видео",
            @"Общие серверы"                 : @"Общие серверы",
            @"Общие друзья"                  : @"Общие соратники",
            @"Обо мне"                       : @"Обо мне",
            @"Роли"                          : @"Звания (Роли)",
            @"Заметка"                       : @"Заметка",
            @"Отмена"                        : @"Отмена",
            @"Сохранить"                     : @"Сохранить ⚔️",
            @"Готово"                        : @"Готово ✓",
            @"Назад"                         : @"Назад",
            @"Закрыть"                       : @"Закрыть",
            @"Подтвердить"                   : @"Подтвердить ⚔️",
            @"Выйти"                         : @"Выйти из Мидланда",
            @"Выход"                         : @"Выйти из Мидланда",
            @"Понятно"                       : @"Понятно",
            @"Загрузка..."                   : @"Загрузка ⚔️...",

            // === На случай английского языка (EN) ===
            @"Home"                          : @"⚔️ Главная",
            @"Notifications"                 : @"🩸 Клеймо",
            @"You"                           : @"🗡️ Гатс",
            @"Messages"                      : @"ЛС (Шёпот)",
            @"Direct Messages"               : @"Личные свитки",
            @"Friends"                       : @"Отряд Сокола",
            @"Add Friends"                   : @"+ В Отряд",
            @"Search"                        : @"🔍 Поиск",
            @"Settings"                      : @"⚙️ Кузница",
            @"Account"                       : @"Аккаунт (Клеймо)",
            @"Appearance"                    : @"Оформление (Броня)",
            @"Accessibility"                 : @"Спец. возможности",
            @"Language"                      : @"Язык Мидланда",
            @"Voice"                         : @"Голос ⚔️",
            @"Shop"                          : @"Лавка Годо",
            @"Quests"                        : @"Охота (Задания)",
            @"Online"                        : @"⚔️ В бою (В сети)",
            @"Offline"                       : @"🌑 В Затмении",
            @"Idle"                          : @"🔥 У костра (АФК)",
            @"Do Not Disturb"                : @"🩸 Затмение (Не бесп.)",
            @"Invisible"                     : @"👻 В тени (Невидим)",
            @"Set Status"                    : @"Задать статус ⚔️",
            @"Edit Profile"                  : @"Изменить профиль ⚔️",
            @"Send"                          : @"Отправить ⚔️",
            @"Reply"                         : @"Ответить",
            @"Forward"                       : @"Переслать",
            @"Edit"                          : @"Изменить ⚔️",
            @"Delete"                        : @"Стереть (Удал.)",
            @"Copy Text"                     : @"Копировать текст",
            @"Pin"                           : @"Прибить (Закреп)",
            @"Add Reaction"                  : @"Наложить печать",
            @"Cancel"                        : @"Отмена",
            @"Save"                          : @"Сохранить ⚔️",
            @"Done"                          : @"Готово ✓",
            @"Back"                          : @"Назад",
            @"Close"                         : @"Закрыть",
            @"Log Out"                       : @"Выйти из Мидланда"
        };
    });
    return dict;
}

static NSArray<NSArray<NSString *> *> *BerserkPrefixes(void) {
    static NSArray<NSArray<NSString *> *> *prefixes = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        prefixes = @[
            @[@"Написать в ",      @"Написать в ⚔️ "],
            @[@"Написать ",        @"Шепнуть "],
            @[@"Сообщение для ",   @"Сообщение для "],
            @[@"В сети — ",        @"⚔️ В бою — "],
            @[@"Не в сети — ",     @"🌑 В Затмении — "],
            @[@"Неактивен — ",     @"🔥 У костра — "],
            @[@"Не беспокоить — ", @"🩸 Не бесп. — "],
            @[@"Message #",        @"Написать в ⚔️ #"],
            @[@"Message @",        @"Шепнуть @"],
            @[@"Online — ",        @"⚔️ В бою — "],
            @[@"Offline — ",       @"🌑 В Затмении — "]
        ];
    });
    return prefixes;
}

static inline NSString *TranslateBerserk(NSString *text) {
    if (!text || ![text isKindOfClass:[NSString class]]) return text;
    NSUInteger len = text.length;
    if (len == 0 || len > 100) return text;

    NSDictionary<NSString *, NSString *> *dict = BerserkDict();
    NSString *replaced = dict[text];
    if (replaced) return replaced;

    NSString *trimmed = [text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (trimmed.length > 0 && trimmed.length != len) {
        NSString *mappedTrimmed = dict[trimmed];
        if (mappedTrimmed) return mappedTrimmed;
    }

    for (NSArray<NSString *> *pair in BerserkPrefixes()) {
        NSString *prefix = pair[0];
        if ([trimmed hasPrefix:prefix]) {
            return [pair[1] stringByAppendingString:[trimmed substringFromIndex:prefix.length]];
        }
    }

    return text;
}

static inline NSAttributedString *TranslateBerserkAttributed(NSAttributedString *attr) {
    if (!attr || attr.length == 0 || attr.length > 100) return attr;
    NSString *orig = attr.string;
    NSString *replaced = TranslateBerserk(orig);
    if (replaced == orig || [replaced isEqualToString:orig]) return attr;
    NSMutableAttributedString *mutableAttr = [attr mutableCopy];
    [mutableAttr replaceCharactersInRange:NSMakeRange(0, mutableAttr.length) withString:replaced];
    return [mutableAttr copy];
}

static void SwizzleInstanceMethod(Class cls, SEL origSEL, SEL swizSEL) {
    if (!cls) return;
    Method origMethod = class_getInstanceMethod(cls, origSEL);
    Method swizMethod = class_getInstanceMethod(cls, swizSEL);
    if (!origMethod || !swizMethod) return;

    class_addMethod(cls, swizSEL, method_getImplementation(swizMethod), method_getTypeEncoding(swizMethod));
    swizMethod = class_getInstanceMethod(cls, swizSEL);

    BOOL added = class_addMethod(cls, origSEL, method_getImplementation(swizMethod), method_getTypeEncoding(swizMethod));
    if (added) {
        class_replaceMethod(cls, swizSEL, method_getImplementation(origMethod), method_getTypeEncoding(origMethod));
    } else {
        method_exchangeImplementations(origMethod, swizMethod);
    }
}

#pragma mark - React Native Fabric Text Hooks

@implementation NSAttributedString (BerserkLang)
- (instancetype)initBerserkAWithString:(NSString *)str {
    return [self initBerserkAWithString:TranslateBerserk(str)];
}
- (instancetype)initBerserkAWithString:(NSString *)str attributes:(NSDictionary<NSAttributedStringKey, id> *)attrs {
    return [self initBerserkAWithString:TranslateBerserk(str) attributes:attrs];
}
@end

@implementation NSMutableAttributedString (BerserkLang)
- (instancetype)initBerserkMWithString:(NSString *)str {
    return [self initBerserkMWithString:TranslateBerserk(str)];
}
- (instancetype)initBerserkMWithString:(NSString *)str attributes:(NSDictionary<NSAttributedStringKey, id> *)attrs {
    return [self initBerserkMWithString:TranslateBerserk(str) attributes:attrs];
}
@end

#pragma mark - UIKit Hooks

@implementation UILabel (BerserkLang)
- (void)berserk_setText:(NSString *)text {
    [self berserk_setText:TranslateBerserk(text)];
}
- (void)berserk_setAttributedText:(NSAttributedString *)attributedText {
    [self berserk_setAttributedText:TranslateBerserkAttributed(attributedText)];
}
@end

@implementation UIButton (BerserkLang)
- (void)berserk_setTitle:(NSString *)title forState:(UIControlState)state {
    [self berserk_setTitle:TranslateBerserk(title) forState:state];
}
@end

@implementation UINavigationItem (BerserkLang)
- (void)berserk_setTitle:(NSString *)title {
    [self berserk_setTitle:TranslateBerserk(title)];
}
@end

@implementation UIBarItem (BerserkLang)
- (void)berserk_setTitle:(NSString *)title {
    [self berserk_setTitle:TranslateBerserk(title)];
}
@end

@implementation UITextField (BerserkLang)
- (void)berserk_setPlaceholder:(NSString *)placeholder {
    [self berserk_setPlaceholder:TranslateBerserk(placeholder)];
}
- (void)berserk_setAttributedPlaceholder:(NSAttributedString *)attributedPlaceholder {
    [self berserk_setAttributedPlaceholder:TranslateBerserkAttributed(attributedPlaceholder)];
}
@end

@implementation NSBundle (BerserkLang)
- (NSString *)berserk_localizedStringForKey:(NSString *)key value:(NSString *)value table:(NSString *)tableName {
    NSString *result = [self berserk_localizedStringForKey:key value:value table:tableName];
    return TranslateBerserk(result);
}
@end

#pragma mark - Entry Point

__attribute__((constructor))
static void InitBerserkLang(void) {
    @autoreleasepool {
        Class concreteAttr = NSClassFromString(@"NSConcreteAttributedString");
        Class concreteMutableAttr = NSClassFromString(@"NSConcreteMutableAttributedString");

        SwizzleInstanceMethod(concreteAttr, @selector(initWithString:), @selector(initBerserkAWithString:));
        SwizzleInstanceMethod(concreteAttr, @selector(initWithString:attributes:), @selector(initBerserkAWithString:attributes:));
        SwizzleInstanceMethod(concreteMutableAttr, @selector(initWithString:), @selector(initBerserkMWithString:));
        SwizzleInstanceMethod(concreteMutableAttr, @selector(initWithString:attributes:), @selector(initBerserkMWithString:attributes:));

        SwizzleInstanceMethod([UILabel class], @selector(setText:), @selector(berserk_setText:));
        SwizzleInstanceMethod([UILabel class], @selector(setAttributedText:), @selector(berserk_setAttributedText:));
        SwizzleInstanceMethod([UIButton class], @selector(setTitle:forState:), @selector(berserk_setTitle:forState:));
        SwizzleInstanceMethod([UINavigationItem class], @selector(setTitle:), @selector(berserk_setTitle:));
        SwizzleInstanceMethod([UIBarItem class], @selector(setTitle:), @selector(berserk_setTitle:));
        SwizzleInstanceMethod([UITextField class], @selector(setPlaceholder:), @selector(berserk_setPlaceholder:));
        SwizzleInstanceMethod([UITextField class], @selector(setAttributedPlaceholder:), @selector(berserk_setAttributedPlaceholder:));
        SwizzleInstanceMethod([NSBundle class], @selector(localizedStringForKey:value:table:), @selector(berserk_localizedStringForKey:value:table:));
    }
}