
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |fswatch
  :entries $ {} $ :default
    {} (:init-fn 'fswatch.test/main!) (:mode :native) (:reload-fn 'fswatch.test/reload!) (:target :native)
      :modules $ []
  :files $ {}
    'fswatch.core $ %{} 'FileEntry
      :defs $ {}
        'FswatchEvent $ %{} 'CodeEntry
          :code $ quote $ defstruct FswatchEvent (:type Tag) (:path String) (:extra String)
          :schema $ quote StructDef
        'FswatchOptions $ %{} 'CodeEntry
          :code $ quote $ defstruct FswatchOptions (:path String) (:duration Number)
          :schema $ quote StructDef
        'fswatch! $ %{} 'CodeEntry
          :doc "|Starts an ordered, cancellable filesystem event stream and returns FfiTask. Native ingress is bounded; overflow fails the task explicitly, so consumers must rescan watched state before restarting. / 启动有序且可取消的文件事件流并返回 FfiTask。原生入口队列有界；溢出会显式失败，消费者重启前必须重新扫描被监听状态。"
          :code $ quote $ defn fswatch! (options cb)
            ffi:task $ &call-dylib-edn-fn (get-dylib-path |/dylibs/libcalcit_fswatch) |fswatch options $ fn (raw-event)
              match (try-struct->map raw-event)
                (:some raw-map)
                  cb $ decode-map-as raw-map FswatchEvent
                (:none) (raise "|fswatch callback expected a Struct event")
          :schema $ quote $ Fn FswatchOptions
            Fn FswatchEvent $ -> Unit
            -> FfiTask
            :open :decode
      :ns $ %{} 'NsEntry $ :code
        quote $ ns fswatch.core $ :require
          fswatch.$meta :refer $ calcit-dirname
          fswatch.util :refer $ get-dylib-path
    'fswatch.test $ %{} 'FileEntry
      :defs $ {}
        'main! $ %{} 'CodeEntry
          :doc "|Starts the fswatch demo and returns its cancellable FfiTask. / 启动 fswatch 示例并返回可取消的 FfiTask。"
          :code $ quote $ defn main! ()
            fswatch! (FswatchOptions :path |sandbox :duration 1000)
              fn (event) (println event) &unit
          :schema $ quote $ Fn (-> FfiTask) (:features :io)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! () &unit
          :schema $ quote $ Fn (-> Unit)
        'run-tests $ %{} 'CodeEntry
          :code $ quote $ defn run-tests () (println "|%%%% test for lib") (println calcit-filename calcit-dirname) &unit
          :schema $ quote $ Fn (-> Unit) (:features :io)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns fswatch.test $ :require
          fswatch.core :refer $ fswatch! FswatchOptions
          fswatch.$meta :refer $ calcit-dirname calcit-filename
    'fswatch.util $ %{} 'FileEntry
      :defs $ {}
        'get-dylib-ext $ %{} 'CodeEntry
          :code $ quote $ defmacro get-dylib-ext ()
            match (&get-os) (:macos |.dylib) (:windows |.dll) (_ |.so)
          :schema $ quote $ Macro
            -> $ Expr String
            :capabilities :platform-read
        'get-dylib-path $ %{} 'CodeEntry
          :code $ quote $ defn get-dylib-path (p)
            str (or-current-path calcit-dirname) p $ get-dylib-ext
          :schema $ quote $ Fn String (-> String)
        'or-current-path $ %{} 'CodeEntry
          :code $ quote $ defn or-current-path (p)
            if (blank? p) |. p
          :schema $ quote $ Fn String (-> String)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns fswatch.util $ :require
          fswatch.$meta :refer $ calcit-dirname calcit-filename
