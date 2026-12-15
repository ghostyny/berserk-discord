#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <objc/runtime.h>

static NSDictionary<NSString *, NSString *> *BerserkDict(void) {
    static NSDictionary<NSString *, NSString *> *dict = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        dict = @{
            // === Основные разделы и навигация (RU) ===
            @"Сообщения"             : @"Шёпот Бехелита",
            @"Личные сообщения"      : @"Шёпот Бехелита",
            @"Друзья"                : @"Отряд Сокола",
            @"Уведомления"           : @"Клеймо горит",
            @"Вы"                    : @"Чёрный Мечник",
            @"Профиль"               : @"Свиток Судьбы",
            @"Настройки"             : @"Кузница Годо",
            @"Настройки пользователя": @"Кузница Годо",
            @"Поиск"                 : @"Поиск Апостолов",
            @"Создать"               : @"Выковать",

            // === Статусы ===
            @"В сети"                : @"В ярости берсерка",
            @"Не в сети"             : @"В Затмении",
            @"Неактивен"             : @"На привале у костра",
            @"Не беспокоить"         : @"Идёт Затмение",
            @"Невидимый"             : @"В Астральном мире",
            @"Установить статус"     : @"Начертить Клеймо",

            // === Чат и каналы ===
            @"Отправить"             : @"Рассечь Драконобоем",
            @"Ответить"              : @"Бросить вызов",
            @"Редактировать"         : @"Перековать",
            @"Удалить"               : @"Принести в жертву",
            @"Копировать текст"      : @"Записать в хронику",
            @"Закрепить"             : @"Прибить к Холму Мечей",
            @"Добавить реакцию"      : @"Наложить печать",
            @"Голосовые каналы"      : @"Рёв Чёрного Мечника",
            @"Текстовые каналы"      : @"Скрижали Мидланда",
            @"Присоединиться"        : @"Шагнуть в Бездну",
            @"Отключиться"           : @"Вырваться из Затмения",
            @"Включить звук"         : @"Снять заклятие тишины",
            @"Отключить звук"        : @"Наложить обет молчания",

            // === Разное и кнопки ===
            @"Заблокированные"       : @"Слуги Руки Бога",
            @"Добавить в друзья"     : @"Принять в Отряд Сокола",
            @"Удалить из друзей"     : @"Изгнать на Холм Мечей",
            @"Заблокировать"         : @"Клеймить как Апостола",
            @"Отмена"                : @"Отступить",
            @"Сохранить"             : @"Высечь в стали",
            @"Готово"                : @"Да будет так",
            @"Выйти"                 : @"Покинуть Мидланд",
            @"Выход"                 : @"Покинуть Мидланд",
            @"Понятно"               : @"Такова причинность",
            @"Загрузка..."           : @"Воля Причинности...",

            // === На случай если интерфейс на английском (EN) ===
            @"Messages"              : @"Шёпот Бехелита",
            @"Direct Messages"       : @"Шёпот Бехелита",
            @"Friends"               : @"Отряд Сокола",
            @"Notifications"         : @"Клеймо горит",
            @"You"                   : @"Чёрный Мечник",
            @"Settings"              : @"Кузница Годо",
            @"Online"                : @"В ярости берсерка",
            @"Offline"               : @"В Затмении",
            @"Idle"                  : @"На привале у костра",
            @"Do Not Disturb"        : @"Идёт Затмение",
            @"Invisible"             : @"В Астральном мире",
            @"Send"                  : @"Рассечь Драконобоем",
            @"Reply"                 : @"Бросить вызов",
            @"Edit"                  : @"Перековать",
            @"Delete"                : @"Принести в жертву",
            @"Cancel"                : @"Отступить",
            @"Save"                  : @"Высечь в стали",
            @"Log Out"               : @"Покинуть Мидланд"
        };
    });
    return dict;
}

static inline NSString *TranslateBerserk(NSString *text) {
    if (!text || ![text isKindOfClass:[NSString class]]) return text;
    if (text.length == 0 || text.length > 80) return text; // Не трогаем длинные сообщения в чате
    NSString *replaced = BerserkDict()[text];
    return replaced ?: text;
}

static inline NSAttributedString *TranslateBerserkAttributed(NSAttributedString *attr) {
    if (!attr || attr.length == 0 || attr.length > 80) return attr;
    NSString *replaced = BerserkDict()[attr.string];
    if (!replaced) return attr;
    NSMutableAttributedString *mutableAttr = [attr mutableCopy];
    [mutableAttr replaceCharactersInRange:NSMakeRange(0, mutableAttr.length) withString:replaced];
    return [mutableAttr copy];
}

static void SwizzleInstanceMethod(Class cls, SEL origSEL, SEL swizSEL) {
    if (!cls) return;
    Method origMethod = class_getInstanceMethod(cls, origSEL);
    Method swizMethod = class_getInstanceMethod(cls, swizSEL);
    if (!origMethod || !swizMethod) return;

    BOOL added = class_addMethod(cls, origSEL, method_getImplementation(swizMethod), method_getTypeEncoding(swizMethod));
    if (added) {
        class_replaceMethod(cls, swizSEL, method_getImplementation(origMethod), method_getTypeEncoding(origMethod));
    } else {
        method_exchangeImplementations(origMethod, swizMethod);
    }
}

#pragma mark - UILabel Hooks

@implementation UILabel (BerserkLang)
- (void)berserk_setText:(NSString *)text {
    [self berserk_setText:TranslateBerserk(text)];
}
- (void)berserk_setAttributedText:(NSAttributedString *)attributedText {
    [self berserk_setAttributedText:TranslateBerserkAttributed(attributedText)];
}
@end

#pragma mark - UIButton Hooks

@implementation UIButton (BerserkLang)
- (void)berserk_setTitle:(NSString *)title forState:(UIControlState)state {
    [self berserk_setTitle:TranslateBerserk(title) forState:state];
}
@end

#pragma mark - UINavigationItem & UIBarItem Hooks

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

#pragma mark - UITextField Placeholder Hook

@implementation UITextField (BerserkLang)
- (void)berserk_setPlaceholder:(NSString *)placeholder {
    [self berserk_setPlaceholder:TranslateBerserk(placeholder)];
}
@end

#pragma mark - NSBundle Localization Hook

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
        SwizzleInstanceMethod([UILabel class], @selector(setText:), @selector(berserk_setText:));
        SwizzleInstanceMethod([UILabel class], @selector(setAttributedText:), @selector(berserk_setAttributedText:));
        SwizzleInstanceMethod([UIButton class], @selector(setTitle:forState:), @selector(berserk_setTitle:forState:));
        SwizzleInstanceMethod([UINavigationItem class], @selector(setTitle:), @selector(berserk_setTitle:));
        SwizzleInstanceMethod([UIBarItem class], @selector(setTitle:), @selector(berserk_setTitle:));
        SwizzleInstanceMethod([UITextField class], @selector(setPlaceholder:), @selector(berserk_setPlaceholder:));
        SwizzleInstanceMethod([NSBundle class], @selector(localizedStringForKey:value:table:), @selector(berserk_localizedStringForKey:value:table:));
    }
}
