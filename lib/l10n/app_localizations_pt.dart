// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Gerenciador de Prompts';

  @override
  String get allPrompts => 'Todos os Prompts';

  @override
  String get favorites => 'Favoritos';

  @override
  String get favoritePrompts => 'Prompts Favoritos';

  @override
  String get categories => 'Categorias';

  @override
  String get searchPrompts => 'Buscar prompts...';

  @override
  String get noPromptsYet => 'Nenhum prompt ainda';

  @override
  String get clickToAddFirst =>
      'Clique no botão + para adicionar seu primeiro prompt';

  @override
  String get newPrompt => 'Novo Prompt';

  @override
  String get editPrompt => 'Editar Prompt';

  @override
  String get title => 'Título';

  @override
  String get enterTitle => 'Digite o título do prompt';

  @override
  String get pleaseEnterTitle => 'Por favor, digite um título';

  @override
  String get category => 'Categoria';

  @override
  String get enterCategory =>
      'Digite a categoria (ex: Programação, Escrita, Análise)';

  @override
  String get general => 'Geral';

  @override
  String get tags => 'Tags';

  @override
  String get enterTags => 'Digite as tags separadas por vírgulas';

  @override
  String get promptContent => 'Conteúdo do Prompt';

  @override
  String get enterPromptContent => 'Digite seu prompt aqui...';

  @override
  String get pleaseEnterContent => 'Por favor, digite o conteúdo do prompt';

  @override
  String get cancel => 'Cancelar';

  @override
  String get create => 'Criar';

  @override
  String get update => 'Atualizar';

  @override
  String get delete => 'Excluir';

  @override
  String get edit => 'Editar';

  @override
  String get deletePrompt => 'Excluir Prompt';

  @override
  String deletePromptConfirmation(String title) {
    return 'Tem certeza que deseja excluir \"$title\"?';
  }

  @override
  String get copyToClipboard => 'Copiar para área de transferência';

  @override
  String get toggleFavorite => 'Alternar favorito';

  @override
  String get promptCopied => 'Prompt copiado para a área de transferência';

  @override
  String get importExport => 'Importar/Exportar';

  @override
  String get importPrompts => 'Importar Prompts';

  @override
  String get exportPromptsJson => 'Exportar Prompts (JSON)';

  @override
  String get exportAsMarkdown => 'Exportar como Markdown';

  @override
  String importedPrompts(int count) {
    return 'Importados $count prompts';
  }

  @override
  String get promptsExportedSuccessfully => 'Prompts exportados com sucesso';

  @override
  String get exportedToMarkdown => 'Exportado para Markdown';

  @override
  String error(String message) {
    return 'Erro: $message';
  }

  @override
  String failedToExportPrompts(String error) {
    return 'Falha ao exportar prompts: $error';
  }

  @override
  String failedToImportPrompts(String error) {
    return 'Falha ao importar prompts: $error';
  }

  @override
  String failedToExportToMarkdown(String error) {
    return 'Falha ao exportar para Markdown: $error';
  }

  @override
  String get invalidImportFileFormat =>
      'Formato de arquivo de importação inválido';

  @override
  String get promptCollection => 'Coleção de Prompts';

  @override
  String exportedOn(String date) {
    return 'Exportado em: $date';
  }

  @override
  String totalPrompts(int count) {
    return 'Total de prompts: $count';
  }

  @override
  String get dateFormat => 'd \'de\' MMM \'de\' yyyy';
}
