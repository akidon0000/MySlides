# デフォルトターゲット: ヘルプを表示
.DEFAULT_GOAL := help

# ターミナル表示用の色設定
SHELL := bash
TXT_RED := $(shell tput -T $$TERM setaf 1)
TXT_GREEN := $(shell tput -T $$TERM setaf 2)
TXT_YELLOW := $(shell tput -T $$TERM setaf 3)
TXT_BLUE := $(shell tput -T $$TERM setaf 4)
TXT_PINK := $(shell tput -T $$TERM setaf 5)
TXT_CYAN := $(shell tput -T $$TERM setaf 6)
TXT_WHITE := $(shell tput -T $$TERM setaf 7)
TXT_BOLD := $(shell tput -T $$TERM bold)
TXT_RESET := $(shell tput -T $$TERM sgr0)

# 改行定義
define NL


endef


## help: このヘルプメッセージを表示
.PHONY: help
help:
	@echo "使用可能なコマンド:"
	@echo ""
	@sed -n 's/^##//p' ${MAKEFILE_LIST} | column -t -s ':' | sed -e 's/^/ /'


## clean: Xcodeのビルドキャッシュをクリーンアップ
.PHONY: clean
clean:
	@echo "$(TXT_BOLD)$(TXT_CYAN)Xcodeのビルドキャッシュをクリーンアップしています...$(TXT_RESET)"
	@-rm -rdf ~/Library/Developer/Xcode/DerivedData/*
	@rm -rf $(defaults read com.apple.dt.Xcode.plist IDECustomDerivedDataLocation)
	@CACHE=$$(getconf DARWIN_USER_CACHE_DIR);\
	 rm -rdf $${CACHE}com.apple.DeveloperTools;\
	 rm -rdf $${CACHE}org.llvm.clang.$(whoami)/ModuleCache;\
	 rm -rdf $${CACHE}org.llvm.clang/ModuleCache;\
	 rm -rdf ~/Library/Caches/com.apple.dt.*/*
	@TMP=$$(getconf DARWIN_USER_TEMP_DIR);\
	 rm -rdf $${TMP}*.swift;\
	 rm -rdf $${TMP}ibtool*;\
	 rm -rdf $${TMP}*IBTOOLD*;\
	 rm -rdf $${TMP}supplementaryOutputs-*;\
	 rm -rdf $${TMP}xcrun_db;\
	 rm -rdf $${TMP}sources-*;\
	 rm -rdf $${TMP}com.apple.dt.*;\
	 rm -rdf $${TMP}com.apple.test.*
	@echo "$(TXT_BOLD)$(TXT_GREEN)Xcodeのビルドキャッシュのクリーンアップが完了しました！$(TXT_RESET)"
