import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('pt'),
    Locale('en'),
  ];

  /// Título da aplicação
  ///
  /// In pt, this message translates to:
  /// **'Gerenciador de Prompts'**
  String get appTitle;

  /// No description provided for @allPrompts.
  ///
  /// In pt, this message translates to:
  /// **'Todos os Prompts'**
  String get allPrompts;

  /// No description provided for @favorites.
  ///
  /// In pt, this message translates to:
  /// **'Favoritos'**
  String get favorites;

  /// No description provided for @favoritePrompts.
  ///
  /// In pt, this message translates to:
  /// **'Prompts Favoritos'**
  String get favoritePrompts;

  /// No description provided for @categories.
  ///
  /// In pt, this message translates to:
  /// **'Categorias'**
  String get categories;

  /// No description provided for @searchPrompts.
  ///
  /// In pt, this message translates to:
  /// **'Buscar prompts...'**
  String get searchPrompts;

  /// No description provided for @noPromptsYet.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum prompt ainda'**
  String get noPromptsYet;

  /// No description provided for @clickToAddFirst.
  ///
  /// In pt, this message translates to:
  /// **'Clique no botão + para adicionar seu primeiro prompt'**
  String get clickToAddFirst;

  /// No description provided for @newPrompt.
  ///
  /// In pt, this message translates to:
  /// **'Novo Prompt'**
  String get newPrompt;

  /// No description provided for @editPrompt.
  ///
  /// In pt, this message translates to:
  /// **'Editar Prompt'**
  String get editPrompt;

  /// No description provided for @title.
  ///
  /// In pt, this message translates to:
  /// **'Título'**
  String get title;

  /// No description provided for @enterTitle.
  ///
  /// In pt, this message translates to:
  /// **'Digite o título do prompt'**
  String get enterTitle;

  /// No description provided for @pleaseEnterTitle.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, digite um título'**
  String get pleaseEnterTitle;

  /// No description provided for @category.
  ///
  /// In pt, this message translates to:
  /// **'Categoria'**
  String get category;

  /// No description provided for @enterCategory.
  ///
  /// In pt, this message translates to:
  /// **'Digite a categoria (ex: Programação, Escrita, Análise)'**
  String get enterCategory;

  /// No description provided for @general.
  ///
  /// In pt, this message translates to:
  /// **'Geral'**
  String get general;

  /// No description provided for @tags.
  ///
  /// In pt, this message translates to:
  /// **'Tags'**
  String get tags;

  /// No description provided for @enterTags.
  ///
  /// In pt, this message translates to:
  /// **'Digite as tags separadas por vírgulas'**
  String get enterTags;

  /// No description provided for @promptContent.
  ///
  /// In pt, this message translates to:
  /// **'Conteúdo do Prompt'**
  String get promptContent;

  /// No description provided for @enterPromptContent.
  ///
  /// In pt, this message translates to:
  /// **'Digite seu prompt aqui...'**
  String get enterPromptContent;

  /// No description provided for @pleaseEnterContent.
  ///
  /// In pt, this message translates to:
  /// **'Por favor, digite o conteúdo do prompt'**
  String get pleaseEnterContent;

  /// No description provided for @cancel.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @create.
  ///
  /// In pt, this message translates to:
  /// **'Criar'**
  String get create;

  /// No description provided for @update.
  ///
  /// In pt, this message translates to:
  /// **'Atualizar'**
  String get update;

  /// No description provided for @delete.
  ///
  /// In pt, this message translates to:
  /// **'Excluir'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In pt, this message translates to:
  /// **'Editar'**
  String get edit;

  /// No description provided for @deletePrompt.
  ///
  /// In pt, this message translates to:
  /// **'Excluir Prompt'**
  String get deletePrompt;

  /// No description provided for @deletePromptConfirmation.
  ///
  /// In pt, this message translates to:
  /// **'Tem certeza que deseja excluir \"{title}\"?'**
  String deletePromptConfirmation(String title);

  /// No description provided for @copyToClipboard.
  ///
  /// In pt, this message translates to:
  /// **'Copiar para área de transferência'**
  String get copyToClipboard;

  /// No description provided for @toggleFavorite.
  ///
  /// In pt, this message translates to:
  /// **'Alternar favorito'**
  String get toggleFavorite;

  /// No description provided for @promptCopied.
  ///
  /// In pt, this message translates to:
  /// **'Prompt copiado para a área de transferência'**
  String get promptCopied;

  /// No description provided for @importExport.
  ///
  /// In pt, this message translates to:
  /// **'Importar/Exportar'**
  String get importExport;

  /// No description provided for @importPrompts.
  ///
  /// In pt, this message translates to:
  /// **'Importar Prompts'**
  String get importPrompts;

  /// No description provided for @exportPromptsJson.
  ///
  /// In pt, this message translates to:
  /// **'Exportar Prompts (JSON)'**
  String get exportPromptsJson;

  /// No description provided for @exportAsMarkdown.
  ///
  /// In pt, this message translates to:
  /// **'Exportar como Markdown'**
  String get exportAsMarkdown;

  /// No description provided for @importedPrompts.
  ///
  /// In pt, this message translates to:
  /// **'Importados {count} prompts'**
  String importedPrompts(int count);

  /// No description provided for @promptsExportedSuccessfully.
  ///
  /// In pt, this message translates to:
  /// **'Prompts exportados com sucesso'**
  String get promptsExportedSuccessfully;

  /// No description provided for @exportedToMarkdown.
  ///
  /// In pt, this message translates to:
  /// **'Exportado para Markdown'**
  String get exportedToMarkdown;

  /// No description provided for @error.
  ///
  /// In pt, this message translates to:
  /// **'Erro: {message}'**
  String error(String message);

  /// No description provided for @failedToExportPrompts.
  ///
  /// In pt, this message translates to:
  /// **'Falha ao exportar prompts: {error}'**
  String failedToExportPrompts(String error);

  /// No description provided for @failedToImportPrompts.
  ///
  /// In pt, this message translates to:
  /// **'Falha ao importar prompts: {error}'**
  String failedToImportPrompts(String error);

  /// No description provided for @failedToExportToMarkdown.
  ///
  /// In pt, this message translates to:
  /// **'Falha ao exportar para Markdown: {error}'**
  String failedToExportToMarkdown(String error);

  /// No description provided for @invalidImportFileFormat.
  ///
  /// In pt, this message translates to:
  /// **'Formato de arquivo de importação inválido'**
  String get invalidImportFileFormat;

  /// No description provided for @promptCollection.
  ///
  /// In pt, this message translates to:
  /// **'Coleção de Prompts'**
  String get promptCollection;

  /// No description provided for @exportedOn.
  ///
  /// In pt, this message translates to:
  /// **'Exportado em: {date}'**
  String exportedOn(String date);

  /// No description provided for @totalPrompts.
  ///
  /// In pt, this message translates to:
  /// **'Total de prompts: {count}'**
  String totalPrompts(int count);

  /// Formato de data usado na aplicação
  ///
  /// In pt, this message translates to:
  /// **'d \'de\' MMM \'de\' yyyy'**
  String get dateFormat;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
