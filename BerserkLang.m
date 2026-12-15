#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <objc/runtime.h>

static NSDictionary<NSString *, NSString *> *BerserkDict(void) {
    static NSDictionary<NSString *, NSString *> *dict = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        dict = @{
            // === Нижняя панель и главные экраны (RU) ===
            @"Главная"                       : @"Мидланд",
            @"Уведомления"                   : @"Клеймо горит",
            @"Вы"                            : @"Чёрный Мечник",
            @"Сообщения"                     : @"Шёпот Бехелита",
            @"Личные сообщения"              : @"Шёпот Бехелита",
            @"Друзья"                        : @"Отряд Сокола",
            @"Добавить друзей"               : @"Призвать в Отряд",
            @"Добавить в друзья"             : @"Принять в Отряд Сокола",
            @"Поиск"                         : @"Поиск Апостолов",
            @"Создать"                       : @"Выковать",
            @"Профиль"                       : @"Свиток Судьбы",
            @"Редактировать профиль"         : @"Перековать Свиток",

            // === Настройки (RU) ===
            @"Настройки"                     : @"Кузница Годо",
            @"Настройки пользователя"        : @"Кузница Годо",
            @"Учётная запись"                : @"Клеймо души",
            @"Аккаунт"                       : @"Клеймо души",
            @"Оформление"                    : @"Броня Берсерка",
            @"Специальные возможности"       : @"Воля Причинности",
            @"Язык"                          : @"Наречие Мидланда",
            @"Голос"                         : @"Боевой клич",
            @"Голос и видео"                 : @"Боевой клич и взор",
            @"Устройства"                    : @"Артефакты",
            @"Подключения"                   : @"Узы судьбы",
            @"Данные и конфиденциальность"   : @"Тайны Руки Бога",
            @"Конфиденциальность и безопасность" : @"Защита от Апостолов",
            @"Семейный центр"                : @"Отряд",
            @"Авторизованные приложения"     : @"Призванные духи",
            @"Дружеские контакты"            : @"Соратники",
            @"Магазин"                       : @"Лавка Годо",
            @"Задания"                       : @"Охота на Апостолов",
            @"Получить Nitro"                : @"Алый Бехелит",
            @"Расширенные"                   : @"Тёмные искусства",
            @"Поддержка"                     : @"Мудрость Рыцаря-Черепа",

            // === Статусы (RU) ===
            @"В сети"                        : @"В ярости берсерка",
            @"Не в сети"                     : @"В Затмении",
            @"Неактивен"                     : @"На привале у костра",
            @"Не беспокоить"                 : @"Идёт Затмение",
            @"Невидимый"                     : @"В Астральном мире",
            @"Задать статус"                 : @"Начертить Клеймо",
            @"Изменить статус"               : @"Начертить Клеймо",
            @"Установить статус"             : @"Начертить Клеймо",

            // === Чат, каналы и действия (RU) ===
            @"Отправить"                     : @"Рассечь Драконобоем",
            @"Ответить"                      : @"Бросить вызов",
            @"Переслать"                     : @"Отправить с вороном",
            @"Редактировать"                 : @"Перековать",
            @"Изменить"                      : @"Перековать",
            @"Удалить"                       : @"Принести в жертву",
            @"Удалить сообщение"             : @"Принести в жертву",
            @"Копировать текст"              : @"Записать в хронику",
            @"Копировать ссылку"             : @"Забрать свиток пути",
            @"Закрепить"                     : @"Прибить к Холму Мечей",
            @"Закрепить сообщение"           : @"Прибить к Холму Мечей",
            @"Добавить реакцию"              : @"Наложить печать",
            @"Реакции"                       : @"Печати",
            @"Создать ветку"                 : @"Прорубить тропу",
            @"Отметить непрочитанным"        : @"Вернуть в память",
            @"Пожаловаться"                  : @"Назвать Апостолом",
            @"Пожаловаться на сообщение"     : @"Назвать Апостолом",
            @"Голосовые каналы"              : @"Рёв Чёрного Мечника",
            @"Текстовые каналы"              : @"Скрижали Мидланда",
            @"Присоединиться"                : @"Шагнуть в Бездну",
            @"Подключиться"                  : @"Шагнуть в Бездну",
            @"Присоединиться к голосовому каналу" : @"Шагнуть в Бездну",
            @"Отключиться"                   : @"Вырваться из Затмения",
            @"Пригласить"                    : @"Призвать в Отряд",
            @"Пригласить друзей"             : @"Призвать соратников",
            @"Участники"                     : @"Воины",
            @"Включить звук"                 : @"Снять заклятие тишины",
            @"Отключить звук"                : @"Наложить обет молчания",
            @"Включить микрофон"             : @"Снять обет молчания",
            @"Выключить микрофон"            : @"Наложить обет молчания",

            // === Профиль и системные кнопки (RU) ===
            @"Заблокированные"               : @"Слуги Руки Бога",
            @"Удалить из друзей"             : @"Изгнать на Холм Мечей",
            @"Заблокировать"                 : @"Клеймить как Апостола",
            @"Игнорировать"                  : @"Отвернуться во мрак",
            @"Написать"                      : @"Шепнуть",
            @"Звонок"                        : @"Клич",
            @"Видео"                         : @"Взор",
            @"Общие серверы"                 : @"Общие поля битв",
            @"Общие друзья"                  : @"Общие соратники",
            @"Обо мне"                       : @"Хроника мечника",
            @"Роли"                          : @"Звания",
            @"Заметка"                       : @"Зарубка на клинке",
            @"Отмена"                        : @"Отступить",
            @"Сохранить"                     : @"Высечь в стали",
            @"Готово"                        : @"Да будет так",
            @"Назад"                         : @"Отступить",
            @"Закрыть"                       : @"Убрать меч",
            @"Подтвердить"                   : @"Свершить жертву",
            @"Выйти"                         : @"Покинуть Мидланд",
            @"Выход"                         : @"Покинуть Мидланд",
            @"Понятно"                       : @"Такова причинность",
            @"Загрузка..."                   : @"Воля Причинности...",

            // === На случай английского языка (EN) ===
            @"Home"                          : @"Мидланд",
            @"Notifications"                 : @"Клеймо горит",
            @"You"                           : @"Чёрный Мечник",
            @"Messages"                      : @"Шёпот Бехелита",
            @"Direct Messages"               : @"Шёпот Бехелита",
            @"Friends"                       : @"Отряд Сокола",
            @"Add Friends"                   : @"Призвать в Отряд",
            @"Search"                        : @"Поиск Апостолов",
            @"Settings"                      : @"Кузница Годо",
            @"Account"                       : @"Клеймо души",
            @"Appearance"                    : @"Броня Берсерка",
            @"Accessibility"                 : @"Воля Причинности",
            @"Language"                      : @"Наречие Мидланда",
            @"Voice"                         : @"Боевой клич",
            @"Shop"                          : @"Лавка Годо",
            @"Quests"                        : @"Охота на Апостолов",
            @"Online"                        : @"В ярости берсерка",
            @"Offline"                       : @"В Затмении",
            @"Idle"                          : @"На привале у костра",
            @"Do Not Disturb"                : @"Идёт Затмение",
            @"Invisible"                     : @"В Астральном мире",
            @"Set Status"                    : @"Начертить Клеймо",
            @"Edit Profile"                  : @"Перековать Свиток",
            @"Send"                          : @"Рассечь Драконобоем",
            @"Reply"                         : @"Бросить вызов",
            @"Forward"                       : @"Отправить с вороном",
            @"Edit"                          : @"Перековать",
            @"Delete"                        : @"Принести в жертву",
            @"Copy Text"                     : @"Записать в хронику",
            @"Pin"                           : @"Прибить к Холму Мечей",
            @"Add Reaction"                  : @"Наложить печать",
            @"Cancel"                        : @"Отступить",
            @"Save"                          : @"Высечь в стали",
            @"Done"                          : @"Да будет так",
            @"Back"                          : @"Отступить",
            @"Close"                         : @"Убрать меч",
            @"Log Out"                       : @"Покинуть Мидланд"
        };
    });
    return dict;
}

static NSArray<NSArray<NSString *> *> *BerserkPrefixes(void) {
    static NSArray<NSArray<NSString *> *> *prefixes = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        prefixes = @[
            @[@"Написать в ",      @"Высечь в "],
            @[@"Написать ",        @"Высечь "],
            @[@"Сообщение для ",   @"Шёпот для "],
            @[@"В сети — ",        @"В ярости берсерка — "],
            @[@"Не в сети — ",     @"В Затмении — "],
            @[@"Неактивен — ",     @"На привале у костра — "],
            @[@"Не беспокоить — ", @"Идёт Затмение — "],
            @[@"Message #",        @"Высечь в #"],
            @[@"Message @",        @"Шёпот @"],
            @[@"Online — ",        @"В ярости берсерка — "],
            @[@"Offline — ",       @"В Затмении — "]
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
