
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |quatrefoil
  :entries $ {} $ :default
    {} (:init-fn 'quatrefoil.app.main/main!) (:reload-fn 'quatrefoil.app.main/reload!) (:target :browser)
      :modules $ []
  :files $ {}
    'quatrefoil.alias $ %{} 'FileEntry
      :defs $ {}
        'DefaultMaterialValue $ %{} 'CodeEntry
          :code $ quote $ defunion DefaultMaterialValue Tag Number
          :schema $ quote UnionDef
        'ResolvedSceneChild $ %{} 'CodeEntry
          :code $ quote $ defunion ResolvedSceneChild quatrefoil.schema/RenderTree (Map Number quatrefoil.schema/RenderTree)
          :schema $ quote UnionDef
        'SceneChild $ %{} 'CodeEntry
          :doc "|A scene child can be a render tree, an optional tree, or a Number-keyed child map."
          :code $ quote $ defunion SceneChild quatrefoil.schema/RenderTree (Option quatrefoil.schema/RenderTree) (Map Number quatrefoil.schema/RenderTree)
          :schema $ quote UnionDef
        'ambient-light $ %{} 'CodeEntry
          :code $ quote $ defmacro ambient-light (props & children)
            quasiquote $ quatrefoil.alias/create-element :ambient-light ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag quatrefoil.schema/PropValue
            & $ Expr SceneChild
            -> $ Expr Shape
        'arrange-children $ %{} 'CodeEntry
          :code $ quote $ defn arrange-children (children0)
            let
                children $ resolve-children children0
              if
                = 1 $ count children
                match (first children)
                  (:some v)
                    if
                      or (map? v) (nil? v) (bool? v) (number? v) (string? v)
                      , v $ let
                          init $ {}
                        assoc init 0 v
                  (:none) ({})
                let
                    init $ {}
                  foldl
                    map-indexed children $ fn (idx p) ([] idx p)
                    , init $ fn (acc pair)
                      let[] (idx p) pair $ assoc acc idx p
          :schema $ quote $ Fn (List C) (-> Dynamic) (:generics C) (:open :decode)
        'arrange-scene-children $ %{} 'CodeEntry
          :code $ quote $ defn arrange-scene-children (children0)
            let
                children $ resolve-scene-children children0
                empty-map $ assert-type ({}) (Map Number quatrefoil.schema/RenderTree)
              if
                = 1 $ count children
                match (first children)
                  (:some first-child)
                    match first-child
                      (Map m) m
                      (quatrefoil.schema/Component c) (assoc empty-map 0 c)
                      (quatrefoil.schema/Shape s) (assoc empty-map 0 s)
                  (:none) empty-map
                foldl
                  range $ count children
                  , empty-map $ fn (acc idx)
                    match (nth children idx)
                      (:some item)
                        match item
                          (quatrefoil.schema/Component c) (assoc acc idx c)
                          (quatrefoil.schema/Shape s) (assoc acc idx s)
                          (Map _) (raise "|nested child map not supported")
                      (:none) acc
          :schema $ quote $ Fn (List SceneChild)
            -> $ Map Number quatrefoil.schema/RenderTree
          :tests $ [] $ %{} 'TestEntry (:name |preserves-optional-and-keyed-children)
            :code $ quote $ let
                child $ group $ {}
              assert=
                {} $ 0 child
                arrange-scene-children $ [] None $ Some child
              assert=
                {} $ 7 child
                arrange-scene-children $ [] $ {} (7 child)
            :tags $ #{} :unit
        'box $ %{} 'CodeEntry
          :code $ quote $ defmacro box (props & children)
            quasiquote $ quatrefoil.alias/create-element :box ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag quatrefoil.schema/PropValue
            & $ Expr SceneChild
            -> $ Expr Shape
        'buffer-object $ %{} 'CodeEntry
          :code $ quote $ defmacro buffer-object (props & children)
            quasiquote $ quatrefoil.alias/create-element :buffer-object ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag quatrefoil.schema/PropValue
            & $ Expr SceneChild
            -> $ Expr Shape
        'create-element $ %{} 'CodeEntry
          :code $ quote $ defn create-element (el-name props children)
            Shape :name el-name :params
              -> props (dissoc :material) (dissoc :event) (dissoc :position) (dissoc :scale) (dissoc :rotation) (dissoc :attributes) (dissoc :on)
              , :position (read-vector-prop props :position) :scale (read-vector-prop props :scale) :material (read-material-prop props) :rotation (read-rotation-prop props) :attributes (read-attributes-prop props) :event (read-event-prop props) :children $ arrange-scene-children children
          :schema $ quote $ Fn Tag (Map Tag quatrefoil.schema/PropValue) (List SceneChild) (-> Shape)
        'default-material $ %{} 'CodeEntry (:doc "|Material of an element that gives no :material.")
          :code $ quote $ def default-material
            {} (:kind :mesh-basic) (:color 0xa0a0a0)
          :schema $ quote $ Map Tag quatrefoil.schema/MaterialValue
        'directional-light $ %{} 'CodeEntry
          :code $ quote $ defmacro directional-light (props & children)
            quasiquote $ quatrefoil.alias/create-element :directional-light ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag quatrefoil.schema/PropValue
            & $ Expr SceneChild
            -> $ Expr Shape
        'flat-values $ %{} 'CodeEntry
          :code $ quote $ defmacro flat-values (& points)
            &let
              chunk $ &list:concat & points
              quasiquote $ [] ~@chunk
          :schema $ quote $ Macro (& Syntax)
            -> $ Expr Dynamic
        'group $ %{} 'CodeEntry
          :code $ quote $ defmacro group (props & children)
            quasiquote $ quatrefoil.alias/create-element :group ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag quatrefoil.schema/PropValue
            & $ Expr SceneChild
            -> $ Expr Shape
        'line $ %{} 'CodeEntry
          :code $ quote $ defmacro line (props & children)
            quasiquote $ quatrefoil.alias/create-element :line ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag quatrefoil.schema/PropValue
            & $ Expr SceneChild
            -> $ Expr Shape
        'line-segments $ %{} 'CodeEntry
          :code $ quote $ defmacro line-segments (props & children)
            quasiquote $ quatrefoil.alias/create-element :line-segments ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag quatrefoil.schema/PropValue
            & $ Expr SceneChild
            -> $ Expr Shape
        'mesh-line $ %{} 'CodeEntry
          :code $ quote $ defmacro mesh-line (props & children)
            quasiquote $ quatrefoil.alias/create-element :mesh-line ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag quatrefoil.schema/PropValue
            & $ Expr SceneChild
            -> $ Expr Shape
        'parametric $ %{} 'CodeEntry
          :code $ quote $ defmacro parametric (props & children)
            quasiquote $ quatrefoil.alias/create-element :parametric ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag quatrefoil.schema/PropValue
            & $ Expr SceneChild
            -> $ Expr Shape
        'plane-reflector $ %{} 'CodeEntry
          :code $ quote $ defmacro plane-reflector (props & children)
            quasiquote $ quatrefoil.alias/create-element :plane-reflector ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag quatrefoil.schema/PropValue
            & $ Expr SceneChild
            -> $ Expr Shape
        'point-light $ %{} 'CodeEntry
          :code $ quote $ defmacro point-light (props & children)
            quasiquote $ quatrefoil.alias/create-element :point-light ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag quatrefoil.schema/PropValue
            & $ Expr SceneChild
            -> $ Expr Shape
        'polyhedron $ %{} 'CodeEntry
          :code $ quote $ defmacro polyhedron (props & children)
            quasiquote $ quatrefoil.alias/create-element :polyhedron ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag quatrefoil.schema/PropValue
            & $ Expr SceneChild
            -> $ Expr Shape
        'prop-to-attribute-value $ %{} 'CodeEntry
          :code $ quote $ defn prop-to-attribute-value (v)
            match v
              (String s) s
              (Tag t) t
              (Symbol s) s
              (Number n) n
              (Bool b) b
              (List xs)
                map xs $ fn (x)
                  match x
                    (Number n) n
                    _ 0
              _ $ raise "|unsupported attribute value"
          :schema $ quote $ Fn quatrefoil.schema/PropValue (-> quatrefoil.schema/AttributeValue)
        'prop-to-material-value $ %{} 'CodeEntry
          :code $ quote $ defn prop-to-material-value (v)
            match v
              (String s) s
              (Tag t) t
              (Symbol s) s
              (Number n) n
              (Bool b) b
              (List xs)
                map xs $ fn (x)
                  match x
                    (Number n) n
                    _ 0
              (Map m)
                foldl (to-pairs m) ({})
                  fn (acc pair)
                    let[] (k u) pair $ assoc acc k $ prop-to-uniform u
              _ $ raise "|unsupported material value"
          :schema $ quote $ Fn quatrefoil.schema/PropValue (-> quatrefoil.schema/MaterialValue)
        'prop-to-uniform $ %{} 'CodeEntry
          :code $ quote $ defn prop-to-uniform (v)
            match v
              (String s) s
              (Tag t) t
              (Symbol s) s
              (Number n) n
              (Bool b) b
              (List xs)
                map xs $ fn (x)
                  match x
                    (Number n) n
                    _ 0
              _ $ raise "|unsupported uniform value"
          :schema $ quote $ Fn quatrefoil.schema/PropValue (-> quatrefoil.schema/UniformValue)
        'read-attributes-prop $ %{} 'CodeEntry
          :code $ quote $ defn read-attributes-prop (props)
            match (get props :attributes)
              (:some raw)
                match raw
                  (List xs)
                    map xs $ fn (item)
                      match item
                        (Map m)
                          foldl (to-pairs m) ({})
                            fn (acc pair)
                              let[] (k v) pair $ assoc acc k $ prop-to-attribute-value v
                        _ $ {}
                  _ $ []
              (:none) ([])
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue)
            -> $ List $ Map Tag quatrefoil.schema/AttributeValue
        'read-event-prop $ %{} 'CodeEntry
          :code $ quote $ defn read-event-prop (props)
            let
                raw-opt $ match (get props :on)
                  (:some v) (Some v)
                  (:none) (get props :event)
                empty-events $ assert-type ({}) (Map Tag quatrefoil.schema/EventHandler)
              match raw-opt
                (:some raw)
                  match raw
                    (Map m)
                      foldl (to-pairs m) empty-events $ fn (acc pair)
                        let[] (k v) pair $ match v
                          (quatrefoil.schema/EventHandler h) (assoc acc k h)
                          _ acc
                    _ empty-events
                (:none) empty-events
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue)
            -> $ Map Tag quatrefoil.schema/EventHandler
        'read-material-prop $ %{} 'CodeEntry
          :code $ quote $ defn read-material-prop (props)
            match (get props :material)
              (:some raw)
                match raw
                  (Map m)
                    foldl (to-pairs m) ({})
                      fn (acc pair)
                        let[] (k v) pair $ assoc acc k $ prop-to-material-value v
                  _ default-material
              (:none) default-material
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue)
            -> $ Map Tag quatrefoil.schema/MaterialValue
        'read-rotation-prop $ %{} 'CodeEntry
          :code $ quote $ defn read-rotation-prop (props)
            match (get props :rotation)
              (:some raw)
                match raw
                  (List xs)
                    Some $ map xs $ fn (x)
                      match x
                        (Number n) n
                        _ 0
                  _ None
              (:none) None
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue)
            -> $ Option $ List Number
        'read-vector-prop $ %{} 'CodeEntry
          :code $ quote $ defn read-vector-prop (props key)
            match (get props key)
              (:some raw)
                let
                    vec3 $ match raw
                      (quaternion.vector/V3 v) (assert-type v quatrefoil.schema/Vec3Value)
                      (List xs)
                        assert-type
                          map xs $ fn (x)
                            match x
                              (Number n) n
                              _ 0
                          , quatrefoil.schema/Vec3Value
                      _ $ raise $ str "|expected Vec3Value for " key
                  Some vec3
              (:none) None
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) Tag
            -> $ Option quatrefoil.schema/Vec3Value
        'rect-area-light $ %{} 'CodeEntry
          :code $ quote $ defmacro rect-area-light (props & children)
            quasiquote $ quatrefoil.alias/create-element :rect-area-light ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag quatrefoil.schema/PropValue
            & $ Expr SceneChild
            -> $ Expr Shape
        'resolve-children $ %{} 'CodeEntry
          :doc "|Children with Options resolved: a some child is unwrapped, a none child is left out, other children stay."
          :code $ quote $ defn resolve-children (children)
            foldl children ([])
              fn (acc child)
                fn-type $ Fn (List Dynamic) Dynamic $ -> (List Dynamic)
                match
                  try-decode-map-as child $ Option Dynamic
                  (:ok optional)
                    match optional
                      (:some item) (append acc item)
                      (:none) acc
                  (:err _) (append acc child)
          :schema $ quote $ Fn (List C)
            -> $ List Dynamic
            :generics C
            :open :decode
        'resolve-scene-children $ %{} 'CodeEntry
          :doc "|Unwrap optional render nodes and retain keyed child maps."
          :code $ quote $ defn resolve-scene-children (children)
            foldl children
              assert-type ([]) (List ResolvedSceneChild)
              fn (acc child)
                match child
                  (Option optional)
                    match optional
                      (:some tree) (append acc tree)
                      (:none) acc
                  (quatrefoil.schema/Component tree) (append acc tree)
                  (quatrefoil.schema/Shape tree) (append acc tree)
                  (Map keyed) (append acc keyed)
          :schema $ quote $ Fn (List SceneChild)
            -> $ List ResolvedSceneChild
        'scene $ %{} 'CodeEntry
          :code $ quote $ defmacro scene (props & children)
            quasiquote $ quatrefoil.alias/create-element :scene ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag quatrefoil.schema/PropValue
            & $ Expr SceneChild
            -> $ Expr Shape
        'shader-mesh $ %{} 'CodeEntry
          :code $ quote $ defmacro shader-mesh (props & children)
            quasiquote $ quatrefoil.alias/create-element :shader-mesh ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag quatrefoil.schema/PropValue
            & $ Expr SceneChild
            -> $ Expr Shape
        'shape $ %{} 'CodeEntry
          :code $ quote $ defmacro shape (props & children)
            quasiquote $ quatrefoil.alias/create-element :shape ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag quatrefoil.schema/PropValue
            & $ Expr SceneChild
            -> $ Expr Shape
        'some-object $ %{} 'CodeEntry
          :code $ quote $ defn some-object (props)
            create-element :some-object props $ []
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (-> Shape)
        'sphere $ %{} 'CodeEntry
          :code $ quote $ defmacro sphere (props & children)
            quasiquote $ quatrefoil.alias/create-element :sphere ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag quatrefoil.schema/PropValue
            & $ Expr SceneChild
            -> $ Expr Shape
        'spline $ %{} 'CodeEntry
          :code $ quote $ defmacro spline (props & children)
            quasiquote $ quatrefoil.alias/create-element :spline ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag quatrefoil.schema/PropValue
            & $ Expr SceneChild
            -> $ Expr Shape
        'spot-light $ %{} 'CodeEntry
          :code $ quote $ defmacro spot-light (props & children)
            quasiquote $ quatrefoil.alias/create-element :spot-light ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag quatrefoil.schema/PropValue
            & $ Expr SceneChild
            -> $ Expr Shape
        'text $ %{} 'CodeEntry
          :code $ quote $ defmacro text (props & children)
            quasiquote $ quatrefoil.alias/create-element :text ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag quatrefoil.schema/PropValue
            & $ Expr SceneChild
            -> $ Expr Shape
        'torus $ %{} 'CodeEntry
          :code $ quote $ defmacro torus (props & children)
            quasiquote $ quatrefoil.alias/create-element :torus ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag quatrefoil.schema/PropValue
            & $ Expr SceneChild
            -> $ Expr Shape
        'tube $ %{} 'CodeEntry
          :code $ quote $ defmacro tube (props & children)
            quasiquote $ quatrefoil.alias/create-element :tube ~props $ [] ~@children
          :schema $ quote $ Macro
            Expr $ Map Tag quatrefoil.schema/PropValue
            & $ Expr SceneChild
            -> $ Expr Shape
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.alias $ :require
          quatrefoil.schema :refer $ Shape Component comp? shape?
    'quatrefoil.app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'comp-back $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-back (on-back)
            box
              {} (:width 16) (:height 4) (:depth 6)
                :position $ [] 60 30 0
                :material $ {} (:kind :mesh-lambert) (:color 0x808080) (:opacity 0.6)
                :on $ {} $ :click
                  quatrefoil.schema/EventHandler :click $ fn (e d!) (on-back d!)
              text $ {} (:text |Back) (:size 4) (:depth 2)
                :position $ [] 0 0 10
                :material $ {} (:kind :mesh-lambert) (:color 0xffcccc)
          :schema $ quote $ Fn
            Fn quatrefoil.schema/DispatchFn (-> Unit) (:features :io :js-ffi :state)
            -> quatrefoil.schema/Component
            :features :io :js-ffi :state
        'comp-container $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-container (store)
            let
                states $ quatrefoil.util.core/state-map-or store :states $ {}
                cursor $ quatrefoil.util.core/state-tags-or states :cursor $ []
                state $ quatrefoil.util.core/state-map-or states :data $ {} (:tab :portal)
                tab $ quatrefoil.util.core/state-tag-or state :tab :portal
              scene ({})
                group
                  {}
                    :scale $ [] 0.01 0.01 0.01
                    :position $ [] 0 1.2 -0.8
                  let
                      as-tree $ fn (t)
                        fn-type $ Fn quatrefoil.schema/RenderTree $ -> quatrefoil.schema/RenderTree
                        , t
                    match tab
                      :portal $ as-tree $ comp-portal
                        fn (next d!)
                          d! cursor $ assoc state :tab next
                      :todolist $ as-tree $ comp-todolist
                        quatrefoil.util.core/state-map-or store :tasks $ {}
                      :demo $ as-tree $ comp-demo
                      :lines $ as-tree $ comp-lines
                      :shapes $ as-tree $ comp-shapes
                      :triflorum $ as-tree $ comp-triflorum
                      :mirror $ as-tree $ comp-mirror (>> states :mirror)
                      :fly $ as-tree $ comp-fly-city (>> states :fly)
                      :quat-tree $ as-tree $ comp-quat-tree
                      :quilling $ as-tree $ comp-quilling
                      :control $ as-tree $ comp-control-demo (>> states :control)
                      :shader $ as-tree $ comp-shader
                      :gltf $ as-tree $ comp-gltf
                      :sphere-grid $ as-tree $ comp-sphere-grid
                      _ $ as-tree $ comp-portal
                        fn (next d!)
                          d! cursor $ assoc state :tab next
                  let
                      opt-back $ if
                        not $ &= tab :portal
                        Some $ assert-type
                          comp-back $ fn (d!)
                            d! cursor $ assoc state :tab :portal
                          , quatrefoil.schema/RenderTree
                        assert-type None $ Option quatrefoil.schema/RenderTree
                    , opt-back
          :schema $ quote $ Fn quatrefoil.schema/StateMap (-> quatrefoil.schema/Component) (:features :io :js-ffi :state)
        'comp-demo $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-demo ()
            group ({})
              box $ {} (:width 16) (:height 4) (:depth 6)
                :position $ [] -40 0 0
                :material $ {} (:kind :mesh-lambert) (:color 0x808080) (:opacity 0.6)
                :event $ {} $ :click
                  quatrefoil.schema/EventHandler :click $ fn (e d!)
                    d! :demo $ quatrefoil.globals/empty-nullish
              sphere $ {} (:radius 8)
                :position $ [] 10 0 0
                :material $ {} (:kind :mesh-lambert) (:opacity 0.6) (:color 0x9050c0)
                :event $ {}
                  :click $ quatrefoil.schema/EventHandler :click $ fn (e d!)
                    d! :canvas $ quatrefoil.globals/empty-nullish
                  :gamepad $ quatrefoil.schema/EventHandler :gamepad $ fn (info elapsed d!) (js/console.log "|first pad event" info) &unit
              sphere $ {} (:radius 8)
                :position $ [] 30 0 0
                :material $ {} (:kind :mesh-lambert) (:opacity 0.6)
                  :color $ hclx 160 80 70
                :event $ {}
                  :click $ quatrefoil.schema/EventHandler :click $ fn (e d!)
                    d! :canvas $ quatrefoil.globals/empty-nullish
                  :gamepad $ quatrefoil.schema/EventHandler :gamepad $ fn (info elapsed d!) (js/console.log "|second pad event" info) &unit
              group ({})
                text $ {} (:text |Quatrefoil) (:size 4) (:depth 2)
                  :position $ [] -30 0 20
                  :material $ {} (:kind :mesh-lambert) (:color 0xffcccc)
              sphere $ {} (:radius 4) (:emissive 0xffffff) (:metalness 0.8) (:color 0x00ff00) (:emissiveIntensity 1) (:roughness 0)
                :position $ [] -10 20 0
                :material $ {} (:kind :mesh-basic) (:color 0xffff55) (:opacity 0.8) (:transparent true)
                :event $ {} $ :click
                  quatrefoil.schema/EventHandler :click $ fn (e d!)
                    d! :canvas $ quatrefoil.globals/empty-nullish
              point-light $ {} (:color 0xffffff) (:intensity 2) (:distance 200)
                :position $ [] 10 20 10
          :schema $ quote $ Fn (-> quatrefoil.schema/Component) (:features :io :js-ffi :state)
        'comp-gltf $ %{} 'CodeEntry
          :code $ quote $ defn comp-gltf ()
            group ({})
              some-object $ {} (:key :sakura)
                :object-loaded? $
                  get @*loaded-objects :sakura
                  , .some?
                :position $ [] 0 -100 -100
                :scale $ [] 200 200 200
              point-light $ {} (:color 0x555555) (:intensity 2.4) (:distance 800)
                :position $ [] 10 100 100
              ambient-light $ {} (:color 0xaaaaaa) (:intensity 1)
          :schema $ quote $ Fn (-> quatrefoil.schema/Shape) (:features :js-ffi :state)
        'comp-sphere-grid $ %{} 'CodeEntry
          :code $ quote $ defn comp-sphere-grid ()
            group ({})
              group ({}) & $ -> (range-3d 8)
                map $ fn (pair)
                  let
                      x $ .unwrap-or (nth pair 0) 0
                      y $ .unwrap-or (nth pair 1) 0
                      z $ .unwrap-or (nth pair 2) 0
                      r 20
                    sphere $ {} (:radius 3)
                      :position $ [] (* r x) (* r y) (* r z)
                      :material $ {} (:kind :mesh-lambert) (:opacity 0.6)
                        :color $ hclx 160 80 70
                      :event $ {}
                        :click $ quatrefoil.schema/EventHandler :click $ fn (e d!)
                          d! :canvas $ quatrefoil.globals/empty-nullish
                        :gamepad $ quatrefoil.schema/EventHandler :gamepad $ fn (info elapsed d!) (js/console.log "|second pad event" info) &unit
              point-light $ {} (:color 0xffffff) (:intensity 2) (:distance 200)
                :position $ [] 10 20 10
          :schema $ quote $ Fn (-> quatrefoil.schema/Shape) (:features :io :js-ffi :state)
        'range-2d $ %{} 'CodeEntry
          :code $ quote $ defn range-2d (n)
            ->
              range
                inc $ negate n
                , n
              mapcat $ fn (i)
                ->
                  range
                    inc $ negate n
                    , n
                  map $ fn (j) ([] i j)
          :schema $ quote $ Fn Number
            -> $ List $ List Number
        'range-3d $ %{} 'CodeEntry
          :code $ quote $ defn range-3d (n)
            ->
              range
                inc $ negate n
                , n
              mapcat $ fn (i)
                ->
                  range
                    inc $ negate n
                    , n
                  mapcat $ fn (j)
                    ->
                      range
                        inc $ negate n
                        , n
                      map $ fn (k) ([] i j k)
          :schema $ quote $ Fn Number
            -> $ List $ List Number
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.app.comp.container $ :require
          quatrefoil.alias :refer $ group box sphere point-light ambient-light scene text some-object
          quatrefoil.core :refer $ defcomp >> hclx
          quatrefoil.app.comp.todolist :refer $ comp-todolist
          quatrefoil.app.comp.portal :refer $ comp-portal
          quatrefoil.app.comp.lines :refer $ comp-lines comp-fly-city
          quatrefoil.app.comp.shapes :refer $ comp-shapes comp-quilling
          quatrefoil.app.comp.triflorum :refer $ comp-triflorum
          quatrefoil.app.comp.mirror :refer $ comp-mirror
          quatrefoil.app.comp.quat-tree :refer $ comp-quat-tree
          quatrefoil.app.comp.control :refer $ comp-control-demo
          quatrefoil.app.comp.shader :refer $ comp-shader
          quatrefoil.globals :refer $ *loaded-objects
    'quatrefoil.app.comp.control $ %{} 'FileEntry
      :defs $ {} $ 'comp-control-demo
        %{} 'CodeEntry
          :code $ quote $ defcomp comp-control-demo (states)
            let
                cursor $ quatrefoil.util.core/state-tags-or states :cursor $ []
                default-state $ assert-type
                  {}
                    :p0 $ v3 0 0 0
                    :v0 0
                    :v1 $ [] 1 1
                    :on? false
                  , quatrefoil.schema/StateMap
                state $ quatrefoil.util.core/state-map-or states :data default-state
                p0 $ match (get state :p0)
                  (:some v)
                    if (js-present? v)
                      match v
                        (quaternion.vector/V3 vec) vec
                        _ $ v3 0 0 0
                      v3 0 0 0
                  (:none) (v3 0 0 0)
                v0 $ quatrefoil.util.core/state-number-or state :v0 0
                v1 $ quatrefoil.util.core/state-numbers-or state :v1 $ [] 1 1
                on? $ quatrefoil.util.core/state-bool-or state :on? false
              group ({})
                comp-pin-point
                  {} (:speed 8) (:label |C) (:color 0xddaaff) (:radius 1) (:opacity 1) (:position p0)
                  fn (next d!)
                    d! cursor $ assoc state :p0 next
                comp-value
                  {} (:speed 0.2) (:show-text? true) (:label |A) (:value v0)
                    :position $ v3 10 0 0
                    :bound $ [] -2 20
                    :color $ hslx 10 90 80
                  fn (v d!)
                    d! cursor $ assoc state :v0 v
                comp-value-2d
                  {} (:label |B) (:value v1)
                    :position $ v3 0 10 0
                    :speed 0.2
                    :color 0xccaaff
                    :show-text? true
                    :fract-length 3
                  fn (v d!)
                    d! cursor $ assoc state :v1 v
                comp-switch
                  {} (:label |Status) (:color 0xaa88ff) (:value on?)
                    :position $ v3 20 0 0
                  fn (v d!)
                    d! cursor $ assoc state :on? v
                point-light $ {} (:color 0xffffff) (:intensity 1) (:distance 200)
                  :position $ v3 20 40 50
          :schema $ quote $ Fn quatrefoil.schema/StateMap (-> quatrefoil.schema/Component) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.app.comp.control $ :require
          quatrefoil.alias :refer $ group box sphere text line tube point-light
          quatrefoil.core :refer $ defcomp hslx
          quaternion.core :refer $ q* &q* v-scale q+
          quaternion.vector :refer $ v3
          quatrefoil.comp.control :refer $ comp-pin-point comp-value comp-value-2d comp-switch
    'quatrefoil.app.comp.lines $ %{} 'FileEntry
      :defs $ {}
        'cloud-fn $ %{} 'CodeEntry
          :code $ quote $ defn cloud-fn (ratio factor)
            let
                nums $ match factor
                  (List xs)
                    map xs $ fn (x)
                      match x
                        (Number n) n
                        _ 1
                  _ $ [] 1 1 1
                f0 $ .unwrap-or (nth nums 0) 1
                f1 $ .unwrap-or (nth nums 1) 1
                f2 $ .unwrap-or (nth nums 2) 1
                deg $ * ratio 20 &PI
                r $ * 160 $ sin deg
                deg2 $ / (* 5 f0 deg) 13
                deg3 $ * 0.02 f1 deg
              []
                * r $ cos deg2
                * 0.6 f2 r $ sin deg3
                * r $ sin deg2
          :schema $ quote $ Fn Number quatrefoil.schema/PropValue
            -> $ List Number
        'comp-fly-city $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-fly-city (states)
            let
                cursor $ quatrefoil.util.core/state-tags-or states :cursor $ []
                default-state $ assert-type
                  {}
                    :buildings $ make-building-data 80
                    :factor $ [] 1 1 1
                  , quatrefoil.schema/StateMap
                state $ quatrefoil.util.core/state-map-or states :data default-state
                rand-shift-fn $ js-cast rand_shift $ Fn Number Number (-> Number)
                buildings $ match (get state :buildings)
                  (:some raw)
                    if (js-present? raw)
                      match raw
                        (List xs)
                          map xs $ fn (item)
                            if (js-present? item)
                              match item
                                (List nums)
                                  map nums $ fn (n)
                                    if (js-present? n)
                                      match n
                                        (Number v) v
                                        _ 0
                                      , 0
                                _ $ [] 0 0 1 1 1
                              [] 0 0 1 1 1
                        _ $ []
                      []
                  (:none) ([])
                factor $ quatrefoil.util.core/state-numbers-or state :factor $ [] 1 1 1
              group ({}) & $ concat horizontal-lines forward-lines
                -> buildings $ map $ fn (vec)
                  let[] (x y w d h) vec $ box $ {} (:width w) (:height h) (:depth d)
                    :position $ [] x (* h 0.5) (+ y)
                    :material $ {} (:kind :mesh-lambert) (:color 0x808080) (:opacity 0.6)
                    :event $ {} $ :click
                      quatrefoil.schema/EventHandler :click $ fn (e d!)
                        d! :demo $ quatrefoil.globals/empty-nullish
                []
                  sphere $ {} (:radius 4) (:emissive 0xffffff) (:metalness 0.8) (:color 0x00ff00) (:emissiveIntensity 1) (:roughness 0)
                    :position $ [] 30 30 40
                    :material $ {} (:kind :mesh-basic) (:color 0xffff55) (:opacity 0.8) (:transparent true)
                    :event $ {} $ :click
                      quatrefoil.schema/EventHandler :click $ fn (e d!)
                        d! cursor $ assoc state :buildings $ make-building-data 80
                  point-light $ {} (:color 0xffff55) (:intensity 2) (:distance 600)
                    :position $ [] 30 20 40
                  tube $ {}
                    :points-fn $ quatrefoil.schema/CurveFn :tube cloud-fn
                    :radius 0.6
                    :tubular-segments 1600
                    :radial-segments 4
                    :factor factor
                    :position $ [] 0 200 0
                    :material $ {} (:kind :mesh-standard) (:color 0xcccc77) (:opacity 1) (:transparent true)
                  sphere $ {} (:radius 4) (:emissive 0xffffff) (:metalness 0.8) (:color 0x00ff00) (:emissiveIntensity 1) (:roughness 0)
                    :position $ [] 0 240 0
                    :material $ {} (:kind :mesh-basic) (:color 0xffff55) (:opacity 0.2) (:transparent true)
                    :event $ {} $ :click
                      quatrefoil.schema/EventHandler :click $ fn (e d!)
                        d! cursor $ assoc state :factor $ [] (rand-shift-fn 1 0.92) (rand-shift-fn 1 0.92) (rand-shift-fn 1 0.92)
                  ambient-light $ {} $ :color 0x444422
          :schema $ quote $ Fn quatrefoil.schema/StateMap (-> quatrefoil.schema/Component) (:features :io :js-ffi :state)
        'comp-lines $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-lines ()
            group ({})
              text $ {} (:text |Lines) (:size 4) (:depth 1)
                :position $ [] 0 0 4
                :material $ {} (:kind :mesh-lambert) (:color 0xffcccc) (:opacity 0.9) (:transparent true)
              line $ {}
                :points $ [] ([] 0 0 0) ([] 3 3 4) ([] 1 4 6) ([] -2 8 0) ([] 2 5 1)
                :position $ [] 0 -10 0
                :material $ {} (:kind :line-dashed) (:color 0xaaaaff) (:opacity 0.9) (:transparent true) (:linewidth 4) (:gapSize 0.5) (:dashSize 0.5)
              mesh-line $ {}
                :points $ [] ([] 0 0 0) ([] 3 3 4) ([] 1 4 6) ([] -2 8 0) ([] 2 5 1)
                :position $ [] 5 -10 0
                :material $ {} (:kind :mesh-line) (:color 0xaaaaff) (:transparent true) (:opacity 0.4) (:depthTest true) (:lineWidth 0.01)
              line-segments $ {}
                :segments $ []
                  [] ([] 0 0 0) ([] 3 3 4)
                  [] ([] 1 4 6) ([] -2 8 0)
                :position $ [] 10 -10 0
                :material $ {} (:kind :line-dashed) (:color 0xaaaaff) (:opacity 0.9) (:transparent true) (:linewidth 4) (:gapSize 0.5) (:dashSize 0.5)
              line-segments $ {}
                :points $ [] ([] 0 0 0) ([] 3 3 4) ([] 1 4 6) ([] -2 8 0)
                :position $ [] 15 -10 0
                :material $ {} (:kind :line-dashed) (:color 0xaaaaff) (:opacity 0.9) (:transparent true) (:linewidth 4) (:gapSize 0.5) (:dashSize 0.5)
              spline $ {}
                :points $ [] ([] 10 10 0) ([] 8 0 0) ([] 18 0 0) ([] 19 6 4) ([] 15 6 4) ([] 13 8 0) ([] 12 5 1)
                :position $ [] 0 0 0
                :material $ {} (:kind :line-dashed) (:color 0xaaaaff) (:opacity 0.9) (:transparent true) (:linewidth 4) (:gapSize 1) (:dashSize 1)
              tube $ {}
                :points-fn $ quatrefoil.schema/CurveFn :tube tube-fn
                :radius 0.8
                :tubular-segments 400
                :radial-segments 20
                :position $ [] -10 0 0
                :material $ {} (:kind :mesh-standard) (:color 0xcccc77) (:opacity 1) (:transparent true)
              point-light $ {} (:color 0xffffff) (:intensity 1.4) (:distance 200)
                :position $ [] 20 40 50
          :schema $ quote $ Fn (-> quatrefoil.schema/Component) (:features :js-ffi)
        'ffi-object $ %{} 'CodeEntry
          :code $ quote $ defn ffi-object (value) value
          :schema $ quote $ Fn T (-> T) (:generics T) (:features :js-ffi)
        'forward-lines $ %{} 'CodeEntry
          :code $ quote $ def forward-lines
            -> (range 20)
              map $ fn (idx)
                let
                    pos $ * 10 $ - idx 10
                  line $ {}
                    :points $ [] ([] pos 0 -200) ([] pos 0 200)
                    :position $ [] 0 0 0
                    :material $ {} (:kind :line-dashed) (:color 0xccccff) (:opacity 0.3) (:transparent true) (:linewidth 2) (:gapSize 0.5) (:dashSize 0.5)
          :schema $ quote $ List quatrefoil.schema/Shape
        'horizontal-lines $ %{} 'CodeEntry
          :code $ quote $ def horizontal-lines
            -> (range 20)
              map $ fn (idx)
                let
                    pos $ * 10 $ - idx 10
                  line $ {}
                    :points $ [] ([] -200 0 pos) ([] 200 0 pos)
                    :position $ [] 0 0 0
                    :material $ {} (:kind :line-dashed) (:color 0xccccff) (:opacity 0.3) (:transparent true) (:linewidth 2) (:gapSize 0.5) (:dashSize 0.5)
          :schema $ quote $ List quatrefoil.schema/Shape
        'js-number $ %{} 'CodeEntry
          :code $ quote $ defn js-number (value)
            quatrefoil.util.core/require-decoded $ try-decode-map-as value 'Number
          :schema $ quote $ Fn Input (-> Number) (:generics Input) (:features :js-ffi)
        'make-building-data $ %{} 'CodeEntry
          :code $ quote $ defn make-building-data (n)
            let
                rand-shift-fn $ js-cast rand_shift $ Fn Number Number (-> Number)
              .map (range n)
                fn (i)
                  [] (rand-shift-fn 0 160) (rand-shift-fn 0 160) (rand-shift-fn 12 8) (rand-shift-fn 8 6) (rand-shift-fn 60 50)
          :schema $ quote $ Fn Number
            -> $ List $ List Number
            :features :js-ffi
        'tube-fn $ %{} 'CodeEntry
          :code $ quote $ defn tube-fn (t factor)
            []
              *
                + 2 $ * t 20
                sin $ * 40 t
              * 30 t
              *
                + 2 $ * t 20
                cos $ * 40 t
          :schema $ quote $ Fn Number quatrefoil.schema/PropValue
            -> $ List Number
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.app.comp.lines $ :require
          quatrefoil.alias :refer $ group box sphere text line line-segments mesh-line spline tube point-light ambient-light
          quatrefoil.core :refer $ defcomp
          |three :as THREE
          |@calcit/std :refer $ rand_shift
    'quatrefoil.app.comp.mirror $ %{} 'FileEntry
      :defs $ {}
        'comp-mirror $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-mirror (states)
            let
                cursor $ quatrefoil.util.core/state-tags-or states :cursor $ []
                state $ quatrefoil.util.core/state-map-or states :data $ {} (:v 0)
                rand-fn $ js-cast rand $ Fn Number (-> Number)
              group ({})
                group ({}) & $ -> (range 2)
                  map $ fn (i)
                    plane-reflector $ {} (:width 40) (:height 40) (:color 0xffaaaa)
                      :rotation $ [] (rand-around 0 1) (rand-around 0 1) (rand-around 0 1)
                      :position $ [] (rand-around 0 100) (rand-around 0 100) (rand-around 0 -20)
                group ({}) & $ -> (range 60)
                  map $ fn (x)
                    shape $ {} (:path heart-path)
                      :scale $ v-scale (v3 1 1 1)
                        pow (rand-fn 0.26) 1.4
                      :rotation $ [] (rand-around 0 1) (rand-around 0 1) (rand-around 0 1)
                      :position $ [] (rand-around 0 50) (rand-around 0 50) (rand-around 20 80)
                      :material $ {} (:kind :mesh-lambert) (:opacity 0.5) (:transparent true) (:color 0xff2225)
                box $ {} (:width 4) (:height 4) (:depth 4)
                  :position $ [] 0 0 0
                  :material $ {} (:kind :mesh-lambert) (:color 0xcccc33) (:opacity 0.6)
                  :event $ {} $ :click
                    quatrefoil.schema/EventHandler :click $ fn (e d!)
                      d! cursor $ assoc state :v $ rand-fn 1
                point-light $ {} (:color 0xff8888) (:intensity 2) (:distance 200)
                  :position $ [] 10 0 0
                ambient-light $ {} (:color 0x666666) (:intencity 1)
          :schema $ quote $ Fn quatrefoil.schema/StateMap (-> quatrefoil.schema/Component) (:features :io :js-ffi :state)
        'heart-path $ %{} 'CodeEntry
          :code $ quote $ def heart-path
            [] (quatrefoil.schema/ShapePathCommand :move-to 25 25) (quatrefoil.schema/ShapePathCommand :bezier-curve-to 25 25 20 50 0 50) (quatrefoil.schema/ShapePathCommand :bezier-curve-to -30 50 -30 15 -30 15) (quatrefoil.schema/ShapePathCommand :bezier-curve-to -30 -5 -10 -27 25 -45) (quatrefoil.schema/ShapePathCommand :bezier-curve-to 60 -22 80 -5 80 15) (quatrefoil.schema/ShapePathCommand :bezier-curve-to 80 15 80 50 50 50) (quatrefoil.schema/ShapePathCommand :bezier-curve-to 35 50 25 25 25 25)
          :schema $ quote $ List quatrefoil.schema/ShapePathCommand
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.app.comp.mirror $ :require
          quatrefoil.alias :refer $ group box sphere shape text line spline tube plane-reflector point-light ambient-light
          quatrefoil.core :refer $ defcomp
          quatrefoil.math :refer $ rand-around
          quaternion.vector :refer $ v-scale v3
          |@calcit/std :refer $ rand
    'quatrefoil.app.comp.portal $ %{} 'FileEntry
      :defs $ {}
        'comp-portal $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-portal (on-change)
            group ({})
              comp-tab :todolist |Todolist ([] -40 30 0) on-change
              comp-tab :demo |Demo ([] 0 30 0) on-change
              comp-tab :lines |Lines ([] 0 20 0) on-change
              comp-tab :shapes |Shapes ([] -40 20 0) on-change
              comp-tab :control "|Control Demo" ([] -40 10 0) on-change
              comp-tab :triflorum |Triflorum ([] 0 10 0) on-change
              comp-tab :mirror "|Mirror.. <3" ([] -40 -0 0) on-change
              comp-tab :fly |Fly ([] 0 0 0) on-change
              comp-tab :quat-tree "|Quat... Tree" ([] -40 -10 0) on-change
              comp-tab :quilling |Quilling ([] -0 -10 0) on-change
              comp-tab :shader |Shader ([] -40 -20 0) on-change
              comp-tab :gltf |GLTF ([] 0 -20 0) on-change
              comp-tab :sphere-grid "|Sphere Grid" ([] -40 -30 0) on-change
              point-light $ {} (:color 0xffffff) (:intensity 1.4) (:distance 200)
                :position $ [] 20 40 50
          :schema $ quote $ Fn
            Fn Tag quatrefoil.schema/DispatchFn (-> Unit) (:features :io :js-ffi :state)
            -> quatrefoil.schema/Component
            :features :io :js-ffi :state
        'comp-tab $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-tab (k title position on-change)
            box
              {} (:width 16) (:height 4) (:depth 6) (:position position)
                :material $ {} (:kind :mesh-lambert)
                  :color $ hslx 60 43 65
                  :opacity 0.6
                  :transparent true
                :on $ {} $ :click
                  quatrefoil.schema/EventHandler :click $ fn (e d!) (on-change k d!)
              text $ {} (:text title) (:size 4) (:depth 1)
                :position $ [] 0 0 4
                :material $ {} (:kind :mesh-lambert) (:opacity 0.9) (:transparent true)
                  :color $ hsluvx 0 30 96
          :schema $ quote $ Fn Tag String (List Number)
            Fn Tag quatrefoil.schema/DispatchFn (-> Unit) (:features :io :js-ffi :state)
            -> quatrefoil.schema/Component
            :features :io :js-ffi :state
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.app.comp.portal $ :require
          quatrefoil.alias :refer $ group box sphere text ambient-light point-light
          quatrefoil.core :refer $ defcomp hslx hsluvx
    'quatrefoil.app.comp.quat-tree $ %{} 'FileEntry
      :defs $ {}
        'TreeLine $ %{} 'CodeEntry
          :code $ quote $ defstruct TreeLine (:from quaternion.core/Quaternion) (:to quaternion.core/Quaternion) (:name Tag) (:line quaternion.core/Quaternion)
          :schema $ quote StructDef
        'TreeTransform $ %{} 'CodeEntry
          :code $ quote $ defstruct TreeTransform (:name Tag) (:vector quaternion.core/Quaternion)
          :schema $ quote StructDef
        'comp-quat-tree $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-quat-tree ()
            let
                p0 $ quaternion 0 0 0 0
                l0 $ quaternion 0 0 30 0
                lines $ generate-lines p0 l0 5 :root
              group ({})
                ambient-light $ {} $ :color 0x444422
                point-light $ {} (:color 0xffffff) (:intensity 1.4) (:distance 200)
                  :position $ [] 20 40 50
                group ({}) & $ -> lines $ map
                  fn (line)
                    let
                        from $ :from line
                        to $ :to line
                        v $ &q- to from
                        size $ q-length v
                      tube $ {}
                        :points-fn $ quatrefoil.schema/CurveFn :tube straight-fn
                        :factor $ {} (:from from) (:to to)
                        :radius $ * 0.04 size
                        :tubular-segments 4
                        :radial-segments 4
                        :position $ v3 -10 0 0
                        :material $ assoc tube-material :color $ pick-color (:name line)
          :schema $ quote $ Fn (-> quatrefoil.schema/Component) (:features :js-ffi)
        'generate-lines $ %{} 'CodeEntry
          :code $ quote $ defn generate-lines (base l0 level name)
            let
                line-to $ &q+ base l0
                line $ TreeLine :from base :to line-to :name name :line l0
              if (> level 0)
                concat ([] line)
                  mapcat transformers $ fn (info)
                    generate-lines line-to
                      &q* l0 $ :vector info
                      dec level
                      :name info
                [] line
          :schema $ quote $ Fn quaternion.core/Quaternion quaternion.core/Quaternion Number Tag
            -> $ List TreeLine
        'leaf-material $ %{} 'CodeEntry
          :code $ quote $ def leaf-material
            {} (:kind :mesh-standard) (:color 0x66cc55) (:opacity 0.5) (:transparent true)
          :schema $ quote $ Map Tag quatrefoil.app.materials/DemoMaterialValue
        'pick-color $ %{} 'CodeEntry
          :code $ quote $ defn pick-color (name)
            match name (:a 0xbbaaff) (:b 0x88bbff) (:c 0x77ccaa) (_ 0xffffff)
          :schema $ quote $ Fn Tag (-> Number)
        'straight-fn $ %{} 'CodeEntry
          :code $ quote $ defn straight-fn (t factor)
            match factor
              (Map factor0)
                match (get factor0 :from)
                  (:some from-v)
                    match from-v
                      (quaternion.core/Quaternion from-q)
                        match (get factor0 :to)
                          (:some to-v)
                            match to-v
                              (quaternion.core/Quaternion to-q)
                                match from-q $
                                  :quaternion w1 x1 y1 z1
                                  match to-q $
                                    :quaternion w2 x2 y2 z2
                                    []
                                      &+ (&* x1 t)
                                        &* x2 $ &- 1 t
                                      &+ (&* y1 t)
                                        &* y2 $ &- 1 t
                                      &+ (&* z1 t)
                                        &* z2 $ &- 1 t
                              _ $ [] 0 0 0
                          (:none) ([] 0 0 0)
                      _ $ [] 0 0 0
                  (:none) ([] 0 0 0)
              _ $ [] 0 0 0
          :schema $ quote $ Fn Number quatrefoil.schema/PropValue
            -> $ List Number
        'transformers $ %{} 'CodeEntry
          :code $ quote $ def transformers
            []
              TreeTransform :name :a :vector $ quaternion 0.7 0.3 0.3 0.1
              TreeTransform :name :b :vector $ quaternion 0.7 0.2 -0.3 -0.43
              TreeTransform :name :c :vector $ quaternion 0.4 -0.44 0.12 0.33
          :schema $ quote $ List TreeTransform
        'tube-material $ %{} 'CodeEntry
          :code $ quote $ def tube-material
            {} (:kind :mesh-standard) (:color 0xcccc77) (:opacity 1) (:transparent true)
          :schema $ quote $ Map Tag quatrefoil.app.materials/DemoMaterialValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.app.comp.quat-tree $ :require
          quatrefoil.alias :refer $ group box sphere text line tube ambient-light point-light
          quatrefoil.core :refer $ defcomp
          quaternion.core :refer $ q* &q* q+ &q+ &q- q-length quaternion
          quaternion.vector :refer $ v-scale %v3 v3
          quatrefoil.app.materials :refer $ cover-line
    'quatrefoil.app.comp.shader $ %{} 'FileEntry
      :defs $ {}
        'comp-shader $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-shader ()
            group ({})
              shader-mesh $ {}
                :attributes $ []
                  {} (:id :position) (:size 3) (:type :f32)
                    :buffer $ concat & $ [] ([] -10 -20 0) ([] 50 0 0) ([] 13 30 0)
                  {} (:id :color) (:size 4) (:type :u8)
                    :buffer $ concat & $ [] ([] 1 0 0 1) ([] 0 1 0 1) ([] 0 0 1 1)
                :material $ {} (:kind :raw-shader)
                  :uniforms $ {}
                  :vertexShader $ inline-shader |demo.vert
                  :fragmentShader $ inline-shader |demo.frag
                  :wireframe false
                  :transparent false
              point-light $ {} (:color 0xffffff) (:intensity 1.4) (:distance 200)
                :position $ [] 20 40 50
          :schema $ quote $ Fn (-> quatrefoil.schema/Component)
        'inline-shader $ %{} 'CodeEntry
          :code $ quote $ defmacro inline-shader (name)
            let
                path $ str |shaders/ name
              quasiquote $ include-text ~path
          :schema $ quote $ Macro (Expr String)
            -> $ Expr String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.app.comp.shader $ :require
          quatrefoil.alias :refer $ group box sphere text line tube ambient-light point-light shader-mesh
          quatrefoil.core :refer $ defcomp
          quaternion.core :refer $ q* &q* v-scale q+ &q+ &q- q-length
          quatrefoil.app.materials :refer $ cover-line
    'quatrefoil.app.comp.shapes $ %{} 'FileEntry
      :defs $ {}
        'box-material $ %{} 'CodeEntry
          :code $ quote $ def box-material
            {} (:kind :mesh-lambert) (:color 0x808080) (:opacity 0.6)
          :schema $ quote $ Map Tag quatrefoil.app.materials/DemoMaterialValue
        'bubble-material $ %{} 'CodeEntry
          :code $ quote $ def bubble-material
            {} (:kind :mesh-basic) (:color 0xffffff) (:opacity 1) (:transparent true)
          :schema $ quote $ Map Tag quatrefoil.app.materials/DemoMaterialValue
        'comp-bubble $ %{} 'CodeEntry
          :code $ quote $ defn comp-bubble (position)
            group ({})
              sphere $ {} (:radius 1) (:emissive 0xffffff) (:metalness 0.8) (:color 0xffffff) (:emissiveIntensity 1) (:roughness 0) (:position position) (:material bubble-material)
              point-light $ {} (:color 0xffffff) (:intensity 2) (:distance 400) (:position position)
          :schema $ quote $ Fn (List Number) (-> quatrefoil.schema/Shape) (:features :js-ffi)
        'comp-quilling $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-quilling ()
            group ({})
              ; comp-bubble $ [] 0 -80 0
              ; comp-bubble $ [] 0 80 0
              ; comp-bubble $ [] 60 40 0
              ; comp-bubble $ [] -80 40 0
              ; comp-bubble $ [] 0 40 80
              ; comp-bubble $ [] 0 40 -60
              ; ambient-light $ {} (:color 0x8888dd) (:intensity 0.8)
              spot-light $ {} (:color 0xffffff) (:intensity 1)
                :position $ [] 0 100 0
                :distance 400
              spot-light $ {} (:color 0xffffff) (:intensity 1)
                :position $ [] 100 0 0
                :distance 400
              spot-light $ {} (:color 0xffffff) (:intensity 1)
                :position $ [] 0 0 100
                :distance 400
              , & $ -> 12 (range)
                map $ fn (idx)
                  parametric $ {}
                    :func $ quatrefoil.schema/CurveFn :parametric paper-fn
                    :data idx
                    :slices 80
                    :stacks 80
                    :position $ [] 0 -40 0
                    :material paper-material
          :schema $ quote $ Fn (-> quatrefoil.schema/Component) (:features :js-ffi)
        'comp-shapes $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-shapes ()
            group ({})
              box $ {} (:width 1) (:height 10) (:depth 10)
                :position $ [] 0 0 0
                :material $ {} (:kind :mesh-lambert) (:opacity 0.8) (:transparent true) (:color 0xffddaa)
              torus $ {} (:r1 10) (:r2 2) (:s1 20) (:s2 40)
                :arc $ * 2 &PI
                :position $ [] 0 0 0
                :material $ {} (:kind :mesh-standard) (:opacity 0.9) (:transparent true) (:roughness 0.5) (:metalness 0.9) (:color 0x9050c0)
              shape $ {}
                :path $ [] (quatrefoil.schema/ShapePathCommand :move-to 0 0) (quatrefoil.schema/ShapePathCommand :line-to 7 2) (quatrefoil.schema/ShapePathCommand :line-to 16 10) (quatrefoil.schema/ShapePathCommand :line-to 20 20) (quatrefoil.schema/ShapePathCommand :line-to 8 17) (quatrefoil.schema/ShapePathCommand :line-to 4 12) (quatrefoil.schema/ShapePathCommand :line-to 0 0)
                :position $ [] 20 0 0
                :material $ {} (:kind :mesh-lambert) (:opacity 0.9) (:transparent true) (:color 0x249825)
              rect-area-light $ {} (:intensity 18) (:width 8) (:color 0xffca00) (:height 30)
                :look-at $ [] -2 0 3
                :position $ [] 13 0 -4
              polyhedron $ {}
                :vertices $ [] ([] 8 4 -2) ([] 4 9 -3) ([] -5 -2 -4) ([] 4 2 8)
                :indices $ [] ([] 0 1 2) ([] 0 1 3) ([] 0 2 3) ([] 1 2 3)
                :radius 10
                :detail 0
                :position $ [] 20 10 10
                :material $ {} (:kind :mesh-lambert) (:opacity 0.9) (:transparent true) (:color 0x9498c5)
              parametric $ {}
                :func $ quatrefoil.schema/CurveFn :parametric wave-fn
                :slices 40
                :stacks 40
                :position $ [] 20 -10 10
                :material $ {} (:kind :mesh-lambert) (:opacity 0.6) (:transparent true) (:color 0xfefea5)
              buffer-object $ {}
                :vertices $ flat-values (0 0 0) (10 0 0) (5 0 8) (5 8 0)
                :indices $ flat-values (0 1 2) (0 2 3) (1 2 3)
                :position $ [] 30 -10 10
                :material $ {} (:kind :mesh-lambert) (:opacity 0.8) (:transparent true) (:color 0xfe2ec5)
              point-light $ {} (:color 0xffffff) (:intensity 1.4) (:distance 200)
                :position $ [] 20 40 50
          :schema $ quote $ Fn (-> quatrefoil.schema/Component) (:features :js-ffi)
        'paper-fn $ %{} 'CodeEntry
          :code $ quote $ defn paper-fn (u v idx-option)
            let
                idx $ match idx-option
                  (:some value)
                    quatrefoil.util.core/require-decoded $ try-decode-map-as value 'Number
                  (:none) 0
                scale 10
                t $ * u &PI 1.8
                t2 $ * 6.7 t
                t3 $ * 4.2 t
                r $ + 2
                  * 0.6 (pow v 3) (pow idx 1.9)
                  * 0.8 scale $ pow v 3
                  * 6 $ * (sin t2)
                    sin $ * 0.5 idx
                x $ * r $ cos t
                y $ * r $ sin t
                h $ +
                  * v scale (+ 1 u) 4 $ pow 0.9 $ / idx 4
                  * 4 $ sin t3
              [] x h y
          :schema $ quote $ Fn Number Number (Option quatrefoil.schema/PropValue)
            -> $ List Number
        'paper-material $ %{} 'CodeEntry
          :code $ quote $ def paper-material
            {} (:kind :mesh-standard) (:roughness 0.99) (; :emissive 0x6611ee) (:metalness 0.02) (:transparent false) (:color 0x6666ff)
          :schema $ quote $ Map Tag quatrefoil.app.materials/DemoMaterialValue
        'wave-fn $ %{} 'CodeEntry
          :code $ quote $ defn wave-fn (u v data)
            [] (* 8 u)
              +
                * 1 $ sin $ + (* 5 &PI v) (* 8 &PI u)
                * 1 $ cos $ + (* 10 &PI v) (* 3 &PI u)
              * 8 v
          :schema $ quote $ Fn Number Number (Option quatrefoil.schema/PropValue)
            -> $ List Number
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.app.comp.shapes $ :require
          quatrefoil.alias :refer $ group box sphere point-light scene text torus shape rect-area-light polyhedron plane-reflector parametric buffer-object flat-values ambient-light directional-light spot-light
          quatrefoil.core :refer $ defcomp
          |three :as THREE
    'quatrefoil.app.comp.todolist $ %{} 'FileEntry
      :defs $ {}
        'DomMouseEvent $ %{} 'CodeEntry
          :code $ quote $ deftrait DomMouseEvent (:pageX 'Number) (:pageY 'Number)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'comp-task $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-task (task idx)
            let
                task-id $ quatrefoil.util.core/state-number-or task :id 0
                task-text $ quatrefoil.util.core/state-string-or task :text |
                done? $ quatrefoil.util.core/state-bool-or task :done? false
              group
                {} $ :position $ [] 0 (* idx -8) 0
                sphere $ {} (:radius 2)
                  :position $ [] -30 0 0
                  :material $ {} (:kind :mesh-lambert) (:opacity 0.8) (:transparent true)
                    :color $ if done? 0x905055 0x9050ff
                  :event $ {} $ :click
                    quatrefoil.schema/EventHandler :click $ fn (event dispatch!) (dispatch! :toggle-task task-id)
                box
                  {} (:width 40) (:height 4) (:depth 1)
                    :material $ {} (:kind :mesh-lambert) (:color 0xcccccc) (:opacity 0.6) (:transparent true)
                    :event $ {} $ :click
                      quatrefoil.schema/EventHandler :click $ fn (event dispatch!)
                        let
                            event0 $ js-cast event DomMouseEvent
                          prompt-at!
                            [] (event0 :pageX) (event0 :pageY)
                            {} $ :initial task-text
                            fn (text)
                              dispatch! :edit-task $ [] task-id text
                              , &unit
                        , &unit
                  text $ {} (:text task-text) (:size 3) (:depth 1)
                    :position $ [] -10 0 0
                    :material $ {} (:kind :mesh-lambert) (:color 0xffcccc) (:opacity 0.8) (:transparent true)
                sphere $ {} (:radius 2)
                  :position $ [] 30 0 0
                  :material $ {} (:kind :mesh-lambert) (:opacity 0.8) (:color 0xff5050) (:transparent true)
                  :event $ {} $ :click
                    quatrefoil.schema/EventHandler :click $ fn (event dispatch!) (dispatch! :delete-task task-id)
          :schema $ quote $ Fn quatrefoil.schema/StateMap Number (-> quatrefoil.schema/Component) (:features :io :js-ffi :state)
        'comp-todolist $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-todolist (tasks)
            group ({})
              group
                {} $ :position $ [] 0 30 0
                box $ {} (:width 40) (:height 6) (:depth 1)
                  :material $ {} (:kind :mesh-lambert) (:color 0xffaaaa) (:opacity 0.9) (:transparent true)
                  :event $ {} $ :click
                    quatrefoil.schema/EventHandler :click $ fn (e d!) (js/console.log |e e)
                      let
                          e0 $ js-cast e DomMouseEvent
                        prompt-at!
                          [] (e0 :pageX) (e0 :pageY)
                          {} $ :initial |
                          fn (text) (d! :add-task text) &unit
                      , &unit
              group
                {} $ :position $ [] 0 20 0
                let
                    task-keys $ .to-list $ keys tasks
                    empty-map $ assert-type ({}) (Map Number quatrefoil.schema/RenderTree)
                  foldl
                    range $ count task-keys
                    , empty-map $ fn (acc idx)
                      match (nth task-keys idx)
                        (:some task-key)
                          let
                              task-id $ match task-key
                                (Number n) n
                                _ idx
                              task-map $ quatrefoil.util.core/state-map-or tasks task-key $ {}
                            assoc acc task-id $ comp-task task-map idx
                        (:none) acc
              point-light $ {} (:color 0xffffff) (:intensity 1.4) (:distance 200)
                :position $ [] 0 20 50
          :schema $ quote $ Fn quatrefoil.schema/StateMap (-> quatrefoil.schema/Component) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.app.comp.todolist $ :require
          quatrefoil.alias :refer $ group box sphere point-light scene text
          quatrefoil.core :refer $ defcomp
          pointed-prompt.core :refer $ prompt-at!
    'quatrefoil.app.comp.triflorum $ %{} 'FileEntry
      :defs $ {}
        'comp-triflorum $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-triflorum ()
            group ({}) & $ concat
              -> (range 100)
                map $ fn (i)
                  tube $ {}
                    :points-fn $ quatrefoil.schema/CurveFn :tube petal-fn
                    :factor i
                    :radius 0.06
                    :tubularSegments 20
                    :radialSegments 8
                    :position $ [] 0 0 0
                    :material $ {} (:kind :mesh-standard) (:color 0x882222) (:opacity 1) (:transparent true)
              -> (range 100)
                map $ fn (i)
                  tube $ {}
                    :points-fn $ quatrefoil.schema/CurveFn :tube yarn-fn
                    :factor i
                    :radius 0.3
                    :tubularSegments 20
                    :radialSegments 8
                    :position $ [] 0 0 0
                    :material $ {} (:kind :mesh-standard) (:color 0xffaaaa) (:opacity 0.27) (:transparent true)
              -> (range 12)
                map $ fn (i)
                  let
                      theta $ * i &PI (sqrt 2) 0.15
                    polyhedron $ {}
                      :vertices $ let
                          r1 1
                          r2 1
                          r3 3
                          th1 $ + theta 1.5
                          th2 $ - theta 1.5
                          th3 $ - theta &PI
                        []
                          []
                            * r1 $ cos th1
                            , 0 $ * r1 $ sin th1
                          []
                            * r1 $ cos th2
                            , 0 $ * r1 $ sin th2
                          []
                            * r3 $ cos theta
                            , 0.5 $ * r3 $ sin theta
                          []
                            * r2 $ cos th3
                            , -2 $ * r2 $ sin th3
                      :indices $ [] ([] 0 1 2) ([] 0 1 3) ([] 0 2 3) ([] 1 2 3)
                      :radius 6
                      :detail 0
                      :position $ let
                          r 8
                        []
                          * r $ cos theta
                          , -0.3 $ * r $ sin theta
                      :material $ {} (:kind :mesh-lambert) (:opacity 0.9) (:transparent true) (:color 0x45cc33)
              []
                tube $ {}
                  :points-fn $ quatrefoil.schema/CurveFn :tube main-branch-fn
                  :radius 0.7
                  :tubularSegments 20
                  :radialSegments 8
                  :position $ [] 0 0 0
                  :material $ {} (:kind :mesh-standard) (:color 0x336622) (:opacity 1) (:transparent true)
                point-light $ {} (:color 0xffffff) (:intensity 1.4) (:distance 200)
                  :position $ [] 0 20 50
          :schema $ quote $ Fn (-> quatrefoil.schema/Component) (:features :js-ffi)
        'main-branch-fn $ %{} 'CodeEntry
          :code $ quote $ defn main-branch-fn (ratio factor)
            [] 0 (* -20 ratio) 0
          :schema $ quote $ Fn Number quatrefoil.schema/PropValue
            -> $ List Number
        'petal-fn $ %{} 'CodeEntry
          :code $ quote $ defn petal-fn (ratio factor)
            let
                i $ match factor
                  (Number n) n
                  _ 0
                theta0 $ * i $ * &PI (sqrt 2)
                theta $ *
                  + i $ * ratio 0.4
                  * &PI $ sqrt 2
              match
                v+
                  let
                      radius $ +
                        * (- 1 ratio) 8
                        * 1.0 $ sqrt $ + 6 i
                    v-scale
                      v3
                        * radius $ cos theta
                        *
                          - 20 $ * i 0.1
                          , ratio
                        * radius $ sin theta
                      , ratio
                  v-scale
                    let
                        radius $ * 0.8 $ sqrt (+ 6 i)
                      v3
                        * radius $ cos theta0
                        *
                          - 20 $ * i 0.1
                          , ratio
                        * radius $ sin theta0
                    - 1 ratio
                (:v3 x y z) ([] x y z)
          :schema $ quote $ Fn Number quatrefoil.schema/PropValue
            -> $ List Number
        'yarn-fn $ %{} 'CodeEntry
          :code $ quote $ defn yarn-fn (ratio factor)
            let
                i $ match factor
                  (Number n) n
                  _ 0
                theta $ *
                  + i $ * ratio 4
                  * &PI $ sqrt 2
              []
                * 1.0
                  sqrt $ + 2 i
                  cos theta
                *
                  - 18 $ * i 0.1
                  , ratio
                * 1.0
                  sqrt $ + 2 i
                  sin theta
          :schema $ quote $ Fn Number quatrefoil.schema/PropValue
            -> $ List Number
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.app.comp.triflorum $ :require
          quatrefoil.alias :refer $ group box sphere text line tube polyhedron point-light
          quatrefoil.core :refer $ defcomp
          quaternion.vector :refer $ v+ v-scale %v3 v3
    'quatrefoil.app.main $ %{} 'FileEntry
      :defs $ {}
        '*store $ %{} 'CodeEntry
          :code $ quote $ defref *store
            {}
              :tasks $ {} $ 100
                {} (:id 100) (:text "|Initial task") (:done? false)
              :states $ {} $ :cursor ([])
          :schema $ quote $ Ref quatrefoil.schema/StateMap
        'DracoLoaderHost $ %{} 'CodeEntry
          :code $ quote $ deftrait DracoLoaderHost
            .setDecoderPath $ Fn DracoLoaderHost String $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GltfHost $ %{} 'CodeEntry
          :code $ quote $ deftrait GltfHost (:scene 'JsObject)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GltfLoaderHost $ %{} 'CodeEntry
          :code $ quote $ deftrait GltfLoaderHost
            .setDRACOLoader $ Fn Self quatrefoil.app.main/DracoLoaderHost $ -> Unit
            .load $ Fn Self String
              Fn JsObject (-> Unit) (:features :io :js-ffi :state)
              Fn JsObject (-> Unit) (:features :io :js-ffi :state)
              Fn JsObject (-> Unit) (:features :io :js-ffi :state)
              -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'dispatch! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch! (op op-data)
            match op
              (List cursor)
                let
                    cursor-val $ assert-type cursor $ JsNullish quatrefoil.schema/StateValue
                    pair $ assert-type ([] cursor-val op-data)
                      List $ JsNullish quatrefoil.schema/StateValue
                  recur :states pair
              (Tag tag)
                let
                    store $ updater @*store tag op-data
                  reset! *store store
                  render-app!
                  , &unit
          :schema $ quote $ Fn quatrefoil.schema/DispatchTarget (JsNullish quatrefoil.schema/StateValue) (-> Unit) (:features :io :js-ffi :state)
        'ffi-object $ %{} 'CodeEntry
          :code $ quote $ defn ffi-object (value) value
          :schema $ quote $ Fn T (-> T) (:generics T) (:features :js-ffi)
        'gltf-scene $ %{} 'CodeEntry
          :code $ quote $ defn gltf-scene (gltf)
            (js-cast gltf 'quatrefoil.app.main/GltfHost) :scene
          :schema $ quote $ Fn JsObject (-> JsObject) (:features :js-ffi)
        'js-number $ %{} 'CodeEntry
          :code $ quote $ defn js-number (value)
            quatrefoil.util.core/require-decoded $ try-decode-map-as value 'Number
          :schema $ quote $ Fn Input (-> Number) (:generics Input) (:features :js-ffi)
        'load-gltf! $ %{} 'CodeEntry
          :code $ quote $ defn load-gltf! (loader url on-load on-progress on-error) (.load loader url on-load on-progress on-error) &unit
          :schema $ quote $ Fn GltfLoaderHost String
            Fn JsObject (-> Unit) (:features :io :js-ffi :state)
            Fn JsObject (-> Unit) (:features :io :js-ffi :state)
            Fn JsObject (-> Unit) (:features :io :js-ffi :state)
            -> Unit
            :features :io :js-ffi :state
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! () (calcit.js/load-console-formatter!)
            (js-cast inject_tree_methods (Fn (-> Unit)))
            start-loading-sakura!
            let
                win $ quatrefoil.util.core/window-metrics
              set-perspective-camera! $ {} (:fov 50) (:near 0.1) (:far 10)
                :position $ v3 0 1.6 1
                :aspect $ / (win :innerWidth) (win :innerHeight)
            let
                canvas-el $ js/document.querySelector |canvas
              if (js-present? canvas-el)
                init-renderer! canvas-el $ {} (:background 0x110022) (:shadow-map? true)
                , &unit
            render-app!
            calcit.js/set! js/window.onkeydown handle-key-event
            render-control!
            handle-control-events
            init-controls!
            println "|App started!"
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! ()
            let
                hud-fn $ js-cast hud! $ Fn String (JsNullish JsObject) (-> Unit)
              if (js-present? build-errors) (hud-fn |error build-errors)
                do
                  hud-fn |ok~ $ quatrefoil.globals/empty-nullish
                  clear-cache!
                  clear-control-loop!
                  handle-control-events
                  render-app!
                  calcit.js/set! js/window.onkeydown handle-key-event
                  println "|Code updated."
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry
          :code $ quote $ defn render-app! () (; println "|Render app:")
            render-canvas! (comp-container @*store) dispatch!
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'set-decoder-path! $ %{} 'CodeEntry
          :code $ quote $ defn set-decoder-path! (loader path) (.setDecoderPath loader path) &unit
          :schema $ quote $ Fn DracoLoaderHost String (-> Unit) (:features :js-ffi)
        'set-draco-loader! $ %{} 'CodeEntry
          :code $ quote $ defn set-draco-loader! (loader draco-loader) (.setDRACOLoader loader draco-loader) &unit
          :schema $ quote $ Fn GltfLoaderHost DracoLoaderHost (-> Unit) (:features :js-ffi)
        'start-loading-sakura! $ %{} 'CodeEntry
          :code $ quote $ defn start-loading-sakura! ()
            let
                loader $ js-cast (calcit.js/new GLTFLoader) GltfLoaderHost
                dracoLoader $ js-cast (calcit.js/new DRACOLoader) DracoLoaderHost
              set-decoder-path! dracoLoader |https://cdn.tiye.me/gltf/
              set-draco-loader! loader dracoLoader
              load-gltf! loader |https://cdn.tiye.me/gltf/fantasy_sakura/scene.gltf
                fn (gltf)
                  swap! *loaded-objects assoc :sakura $ gltf-scene gltf
                  js/console.info "|gltf loaded"
                  render-app!
                  , &unit
                fn (xhr) &unit
                fn (err) (js/console.log err) &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.app.main $ :require
          quatrefoil.core :refer $ render-canvas! *global-tree clear-cache! init-renderer! init-controls! handle-key-event handle-control-events
          quatrefoil.globals :refer $ *loaded-objects
          quatrefoil.app.comp.container :refer $ comp-container
          quatrefoil.dsl.object3d-dom :refer $ on-canvas-click
          quatrefoil.app.updater :refer $ updater
          quaternion.vector :refer $ v3
          |three :as THREE
          touch-control.core :refer $ render-control! control-states start-control-loop! clear-control-loop!
          |bottom-tip :default hud!
          |./calcit.build-errors :default build-errors
          quatrefoil.dsl.object3d-dom :refer $ set-perspective-camera!
          |three/examples/jsm/postprocessing/UnrealBloomPass :refer $ UnrealBloomPass
          |three/examples/jsm/loaders/GLTFLoader :refer $ GLTFLoader
          |three/examples/jsm/loaders/DRACOLoader :refer $ DRACOLoader
          |@quatrefoil/utils :refer $ inject_tree_methods
    'quatrefoil.app.materials $ %{} 'FileEntry
      :defs $ {}
        'DemoMaterialValue $ %{} 'CodeEntry
          :code $ quote $ defunion DemoMaterialValue Tag Number Bool
          :schema $ quote UnionDef
        'cover-line $ %{} 'CodeEntry
          :code $ quote $ def cover-line
            {} (:kind :line-basic) (:color 0xaaaaff) (:opacity 0.9) (:transparent true)
          :schema $ quote $ Map Tag DemoMaterialValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.app.materials
    'quatrefoil.app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry
          :code $ quote $ defn updater (store op op-data)
            match op
              :states $ update-states store op-data
              :add-task $ let
                  tasks $ quatrefoil.util.core/state-map-or store :tasks $ {}
                  text $ if (js-present? op-data)
                    match op-data
                      (String s) s
                      _ |
                    , |
                  id $ shared/now-ms
                  new-task $ assert-type
                    {} (:id id) (:text text) (:done? false)
                    , quatrefoil.schema/StateMap
                assoc store :tasks $ assoc tasks id new-task
              :delete-task $ let
                  tasks $ quatrefoil.util.core/state-map-or store :tasks $ {}
                  task-id $ if (js-present? op-data)
                    match op-data
                      (Number n) n
                      _ 0
                    , 0
                assoc store :tasks $ dissoc tasks task-id
              :toggle-task $ let
                  tasks $ quatrefoil.util.core/state-map-or store :tasks $ {}
                  task-id $ if (js-present? op-data)
                    match op-data
                      (Number n) n
                      _ 0
                    , 0
                  task $ quatrefoil.util.core/state-map-or tasks task-id $ {}
                  done? $ quatrefoil.util.core/state-bool-or task :done? false
                assoc store :tasks $ assoc tasks task-id $ assoc task :done? (not done?)
              :edit-task $ let
                  tasks $ quatrefoil.util.core/state-map-or store :tasks $ {}
                  pair $ if (js-present? op-data)
                    match op-data
                      (List xs) xs
                      _ $ []
                    []
                  task-id $ match (first pair)
                    (:some v)
                      if (js-present? v)
                        match v
                          (Number n) n
                          _ 0
                        , 0
                    (:none) 0
                  text $ match (last pair)
                    (:some v)
                      if (js-present? v)
                        match v
                          (String s) s
                          _ |
                        , |
                    (:none) |
                  task $ quatrefoil.util.core/state-map-or tasks task-id $ {}
                assoc store :tasks $ assoc tasks task-id $ assoc task :text text
              _ store
          :schema $ quote $ Fn quatrefoil.schema/StateMap Tag (JsNullish quatrefoil.schema/StateValue) (-> quatrefoil.schema/StateMap) (:features :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.app.updater $ :require
          quatrefoil.cursor :refer $ update-states
          js-ffi.shared :as shared
    'quatrefoil.comp.control $ %{} 'FileEntry
      :defs $ {}
        'comp-2d-control $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-2d-control (state cursor field position speed color)
            sphere $ {} (:radius 1) (:emissive 0xffffff) (:metalness 0.8) (:color 0x00ff00) (:emissiveIntensity 1) (:roughness 0) (:position position)
              :material $ {} (:kind :mesh-basic) (:color color) (:opacity 0.3) (:transparent true)
              :event $ {} $ :control
                quatrefoil.schema/EventHandler :control $ fn (states delta elapse d!)
                  let
                      v $ quatrefoil.util.core/state-numbers-or state field $ [] 0 0
                      x0 $ .unwrap-or (nth v 0) 0
                      y0 $ .unwrap-or (nth v 1) 0
                      dx $ * speed elapse $ .unwrap-or (nth delta 0) 0
                      dy $ * speed elapse $ .unwrap-or (nth delta 1) 0
                    d! cursor $ assoc state field $ [] (+ x0 dx) (+ y0 dy)
          :schema $ quote $ Fn quatrefoil.schema/StateMap (List Tag) Tag quatrefoil.schema/Vec3Value Number Number (-> quatrefoil.schema/Component) (:features :io :js-ffi :state)
        'comp-pin-point $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-pin-point (options on-change)
            let
                position $ match (get options :position)
                  (:some p)
                    match p
                      (quaternion.vector/V3 v) v
                      _ $ v3 0 0 0
                  (:none) (v3 0 0 0)
                speed $ quatrefoil.util.core/prop-number-or options :speed 1
                text-color $ quatrefoil.util.core/prop-number-or options :text-color 0xaaaaff
              group
                {} $ :position position
                sphere $ {} (:emissive 0xffffff) (:metalness 0.8) (:emissiveIntensity 1) (:roughness 0)
                  :position $ v3 0 0 0
                  :radius $ quatrefoil.util.core/prop-number-or options :radius 1
                  :material $ {} (:kind :mesh-lambert) (:transparent true)
                    :color $ quatrefoil.util.core/prop-number-or options :color 0xaaaaff
                    :opacity $ quatrefoil.util.core/prop-number-or options :opacity 0.7
                  :event $ {}
                    :control $ quatrefoil.schema/EventHandler :control $ fn (states delta elapse d!)
                      let
                          next-pos $ &v+ position $ to-viewer-axis
                            * speed $ .unwrap-or (nth delta 0) 0
                            * speed $ .unwrap-or (nth delta 1) 0
                            , 0
                        on-change next-pos d!
                    :gamepad $ quatrefoil.schema/EventHandler :gamepad $ fn (info elapsed d!) (js/console.log info)
                      let
                          rightward $ :rightward info
                          upward $ :upward info
                          forward-v3 $ :forward info
                          dx $ :dx info
                          dy $ :dy info
                          v2 $ :v2 info
                          speeding $ * speed $ if (:b info) 8 1
                          forward $ * speeding elapsed v2 $ if (:a info) -1 1
                          next-pos $ v+ position
                            v-scale rightward $ * speeding elapsed dx
                            v-scale upward $ * -1 speeding elapsed dy
                            v-scale forward-v3 forward
                        on-change next-pos d!
                let
                    opt-label $ match (get options :label)
                      (:some raw-label)
                        Some $ assert-type
                          text $ {}
                            :position $ v3 -0.6 2 0
                            :text $ match raw-label
                              (String s) s
                              (Number n) (.to-string n)
                              (Tag t) (.to-string t)
                              _ |
                            :material $ {} (:kind :mesh-lambert) (:color text-color) (:opacity 0.9) (:transparent true)
                            :size $ quatrefoil.util.core/prop-number-or options :text-size 1
                            :depth 0.5
                          , quatrefoil.schema/RenderTree
                      (:none)
                        assert-type None $ Option quatrefoil.schema/RenderTree
                  , opt-label
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue)
            Fn quaternion.vector/V3 quatrefoil.schema/DispatchFn (-> Unit) (:features :io :js-ffi :state)
            -> quatrefoil.schema/Component
            :features :io :js-ffi :state
        'comp-switch $ %{} 'CodeEntry
          :code $ quote $ defn comp-switch (options on-toggle)
            let
                value $ quatrefoil.util.core/prop-bool-or options :value false
                color $ quatrefoil.util.core/prop-number-or options :color 0xffffff
                text-color $ quatrefoil.util.core/prop-number-or options :text-color color
                label $ quatrefoil.util.core/prop-string-or options :label |On
              group
                {} $ :position $ match (get options :position)
                  (:some p) p
                  (:none) ([] 0 0 0)
                sphere $ {} (:emissive 0xffffff) (:metalness 0.8) (:emissiveIntensity 1) (:roughness 0)
                  :radius $ &* (quatrefoil.util.core/prop-number-or options :radius 1) (if value 1 0.8)
                  :material $ {} (:kind :mesh-lambert) (:color color) (:transparent true)
                    :opacity $ if value (quatrefoil.util.core/prop-number-or options :opacity 0.8) 0.3
                  :event $ {} $ :click
                    quatrefoil.schema/EventHandler :click $ fn (e d!)
                      on-toggle (not value) d!
                text $ {}
                  :position $ [] 1.6 -0.8 0
                  :text label
                  :material $ {} (:kind :mesh-lambert) (:color text-color) (:opacity 0.9) (:transparent true)
                  :size 2
                  :depth 0.5
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue)
            Fn Bool quatrefoil.schema/DispatchFn (-> Unit) (:features :io :js-ffi :state)
            -> quatrefoil.schema/Shape
            :features :io :js-ffi :state
        'comp-value $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-value (options on-change)
            let
                value $ quatrefoil.util.core/prop-number-or options :value 0
                speed $ quatrefoil.util.core/prop-number-or options :speed 1
                color $ quatrefoil.util.core/prop-number-or options :color 0xffffff
                text-color $ quatrefoil.util.core/prop-number-or options :text-color color
                text-size $ quatrefoil.util.core/prop-number-or options :text-size 1
                bound $ quatrefoil.util.core/prop-numbers-or options :bound $ [] 0 1
                label $ quatrefoil.util.core/prop-string-or options :label |
              group
                {} $ :position $ match (get options :position)
                  (:some p) p
                  (:none) ([] 0 0 0)
                sphere $ {} (:emissive 0xffffff) (:metalness 0.8) (:emissiveIntensity 1) (:roughness 0)
                  :radius $ quatrefoil.util.core/prop-number-or options :radius 1
                  :material $ {} (:kind :mesh-lambert) (:color color) (:transparent true)
                    :opacity $ quatrefoil.util.core/prop-number-or options :opacity 0.6
                  :event $ {}
                    :control $ quatrefoil.schema/EventHandler :control $ fn (move delta elapse d!)
                      let
                          dx $ * speed elapse $ .unwrap-or (nth delta 1) 0
                          w2 $ + dx value
                          up $ .unwrap-or (nth bound 1) 1
                          low $ .unwrap-or (nth bound 0) 0
                        on-change
                          cond
                              > w2 up
                              , up
                            (< w2 low) low
                            true w2
                          , d!
                    :gamepad $ quatrefoil.schema/EventHandler :gamepad $ fn (info elapsed d!)
                      let
                          speeding $ * speed $ if (:b info) 8 1
                        on-change
                          + value $ * elapsed speeding $ :dx info
                          , d!
                let
                    opt-text $ if (quatrefoil.util.core/prop-bool-or options :show-text? false)
                      Some $ assert-type
                        text $ {}
                          :position $ [] -1.6 2 0
                          :text $ let
                              prefix $ if (blank? label) | $ str label "| "
                            str prefix $ .format value $ quatrefoil.util.core/prop-number-or options :fract-length 2
                          :material $ {} (:kind :mesh-lambert) (:color text-color) (:opacity 0.9) (:transparent true)
                          :size text-size
                          :depth 0.5
                        , quatrefoil.schema/RenderTree
                      assert-type None $ Option quatrefoil.schema/RenderTree
                  , opt-text
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue)
            Fn Number quatrefoil.schema/DispatchFn (-> Unit) (:features :io :js-ffi :state)
            -> quatrefoil.schema/Component
            :features :io :js-ffi :state
        'comp-value-2d $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-value-2d (options on-change)
            let
                v $ quatrefoil.util.core/prop-numbers-or options :value $ [] 0 0
                speed $ quatrefoil.util.core/prop-number-or options :speed 1
                color $ quatrefoil.util.core/prop-number-or options :color 0xaaaaff
                text-color $ quatrefoil.util.core/prop-number-or options :text-color color
                text-size $ quatrefoil.util.core/prop-number-or options :text-size 1
                fract-len $ quatrefoil.util.core/prop-number-or options :fract-length 2
                label $ quatrefoil.util.core/prop-string-or options :label |
              group
                {} $ :position $ match (get options :position)
                  (:some p) p
                  (:none) ([] 0 0 0)
                sphere $ {} (:radius 1) (:emissive 0xffffff) (:metalness 0.8) (:emissiveIntensity 1) (:roughness 0)
                  :material $ {} (:kind :mesh-lambert) (:color color) (:opacity 0.7) (:transparent true)
                  :event $ {}
                    :control $ quatrefoil.schema/EventHandler :control $ fn (states delta elapse d!)
                      let
                          x0 $ .unwrap-or (nth v 0) 0
                          y0 $ .unwrap-or (nth v 1) 0
                          dx $ * speed elapse $ .unwrap-or (nth delta 0) 0
                          dy $ * speed elapse $ .unwrap-or (nth delta 1) 0
                        on-change
                          [] (+ x0 dx) (+ y0 dy)
                          , d!
                    :gamepad $ quatrefoil.schema/EventHandler :gamepad $ fn (info elapsed d!)
                      let
                          x0 $ .unwrap-or (nth v 0) 0
                          y0 $ .unwrap-or (nth v 1) 0
                          speeding $ * speed $ if (:b info) 8 1
                          dx $ * elapsed speeding $ :dx info
                          dy $ * elapsed speeding $ :dy info
                        on-change
                          [] (+ x0 dx) (- y0 dy)
                          , d!
                let
                    opt-text $ if (quatrefoil.util.core/prop-bool-or options :show-text? false)
                      Some $ assert-type
                        text $ {}
                          :position $ [] -2 2 0
                          :text $ let
                              prefix $ if (blank? label) | $ str label "| "
                            str prefix
                              .format
                                .unwrap-or (nth v 0) 0
                                , fract-len
                              , "|, " $ .format
                                .unwrap-or (nth v 1) 0
                                , fract-len
                          :material $ {} (:kind :mesh-lambert) (:color text-color) (:opacity 0.9) (:transparent true)
                          :size text-size
                          :depth 1
                        , quatrefoil.schema/RenderTree
                      assert-type None $ Option quatrefoil.schema/RenderTree
                  , opt-text
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue)
            Fn (List Number) quatrefoil.schema/DispatchFn (-> Unit) (:features :io :js-ffi :state)
            -> quatrefoil.schema/Component
            :features :io :js-ffi :state
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.comp.control $ :require
          quatrefoil.alias :refer $ group box sphere text line tube point-light
          quatrefoil.core :refer $ defcomp
          quaternion.core :refer $ q* &q* q+
          quaternion.vector :refer $ v-scale &v+ v+ v3
          quatrefoil.app.materials :refer $ cover-line
          quatrefoil.core :refer $ to-viewer-axis
    'quatrefoil.core $ %{} 'FileEntry
      :defs $ {}
        '*tmp-changes $ %{} 'CodeEntry
          :code $ quote $ defref *tmp-changes ([])
          :schema $ quote $ Ref (List quatrefoil.schema/ScenePatch)
        '>> $ %{} 'CodeEntry
          :code $ quote $ defn >> (states k)
            let
                parent-cursor $ quatrefoil.util.core/state-tags-or states :cursor $ []
                branch $ quatrefoil.util.core/state-map-or states k $ {}
              assoc branch :cursor $ append parent-cursor k
          :schema $ quote $ Fn quatrefoil.schema/StateMap Tag (-> quatrefoil.schema/StateMap) (:features :js-ffi)
        'CameraControl $ %{} 'CodeEntry
          :code $ quote $ defenum CameraControl (:shift Number) (:angle Number) (:move Number Number Number)
          :schema $ quote EnumDef
        'CameraPositionHost $ %{} 'CodeEntry
          :code $ quote $ deftrait CameraPositionHost (:position 'VectorCoordinatesHost)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'ControllerModelFactoryHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ControllerModelFactoryHost
            .createControllerModel $ Fn quatrefoil.core/ControllerModelFactoryHost quatrefoil.core/Object3DGroupHost $ -> quatrefoil.core/Object3DGroupHost
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'ControllerRayHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ControllerRayHost (:matrixWorld 'JsObject)
            .addEventListener $ Fn quatrefoil.core/ControllerRayHost String
              Fn JsObject (-> Unit) (:features :io :js-ffi :state)
              -> Unit
            :rotation 'quatrefoil.core/VectorCoordinatesHost
          :ffi $ {} (:kind :external-object) (:platform :browser)
          :schema $ quote Trait
        'ControllerRaycasterHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ControllerRaycasterHost
            .setFromXRController $ Fn quatrefoil.core/ControllerRaycasterHost quatrefoil.core/ControllerRayHost $ -> quatrefoil.core/ControllerRaycasterHost
            .intersectObjects $ Fn quatrefoil.core/ControllerRaycasterHost JsObject $ -> quatrefoil.dsl.object3d-dom/JsArrayHost
          :ffi $ {} (:kind :external-object) (:platform :browser)
          :schema $ quote Trait
        'CoreBufferGeometryHost $ %{} 'CodeEntry
          :code $ quote $ deftrait CoreBufferGeometryHost
            .setFromPoints $ Fn CoreBufferGeometryHost JsObject $ -> JsObject
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'CoreJsArrayHost $ %{} 'CodeEntry
          :code $ quote $ deftrait CoreJsArrayHost
            .push $ Fn Self JsObject $ -> Number
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GamepadButtonHost $ %{} 'CodeEntry
          :code $ quote $ deftrait GamepadButtonHost (:value 'Number)
          :ffi $ {} (:kind :external-object) (:platform :browser)
          :schema $ quote Trait
        'GamepadCollectionHost $ %{} 'CodeEntry
          :code $ quote $ deftrait GamepadCollectionHost (:length 'Number)
            .at $ Fn Self Number $ -> (JsNullish JsObject)
          :ffi $ {} (:kind :external-object) (:platform :browser)
          :schema $ quote Trait
        'GamepadHost $ %{} 'CodeEntry
          :code $ quote $ deftrait GamepadHost (:axes 'quatrefoil.core/GamepadCollectionHost) (:buttons 'quatrefoil.core/GamepadCollectionHost)
          :ffi $ {} (:kind :external-object) (:platform :browser)
          :schema $ quote Trait
        'HandModelFactoryHost $ %{} 'CodeEntry
          :code $ quote $ deftrait HandModelFactoryHost
            .createHandModel $ Fn quatrefoil.core/HandModelFactoryHost quatrefoil.core/Object3DGroupHost $ -> quatrefoil.core/Object3DGroupHost
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'HsluvHost $ %{} 'CodeEntry
          :code $ quote $ deftrait HsluvHost (:hsluv_h 'Number) (:hsluv_s 'Number) (:hsluv_l 'Number) (:rgb_r 'Number) (:rgb_g 'Number) (:rgb_b 'Number)
            .hsluvToRgb $ Fn HsluvHost $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :hsluv_h :hsluv_l :hsluv_s
          :schema $ quote Trait
        'KeyboardEventHost $ %{} 'CodeEntry
          :code $ quote $ deftrait KeyboardEventHost (:key 'String) (:shiftKey 'Bool)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'Object3DGroupHost $ %{} 'CodeEntry
          :code $ quote $ deftrait Object3DGroupHost (:name 'String) (:scale 'quatrefoil.core/VectorCoordinatesHost)
            .add $ Fn quatrefoil.core/Object3DGroupHost quatrefoil.core/Object3DGroupHost $ -> quatrefoil.core/Object3DGroupHost
            .clone $ Fn quatrefoil.core/Object3DGroupHost $ -> quatrefoil.core/Object3DGroupHost
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :name
          :schema $ quote Trait
        'PerspectiveCameraHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PerspectiveCameraHost (requires ThreeCameraHost) (:aspect Number)
            .updateProjectionMatrix $ Fn Self $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :aspect
          :schema $ quote Trait
        'RectAreaLightUniformsLibHost $ %{} 'CodeEntry
          :code $ quote $ deftrait RectAreaLightUniformsLibHost
            .init $ Fn Self $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'RendererXrHost $ %{} 'CodeEntry
          :code $ quote $ deftrait RendererXrHost (:xr 'quatrefoil.core/WebXRManagerHost)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'ThreeCameraHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ThreeCameraHost (requires CameraPositionHost) (:quaternion JsObject)
            .lookAt $ Fn Self JsObject $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'ThreeColorHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ThreeColorHost
            .setRGB $ Fn Self Number Number Number $ -> Self
            .setHSL $ Fn Self Number Number Number $ -> Self
            .getHex $ Fn Self $ -> Number
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'ThreeVector3Host $ %{} 'CodeEntry
          :code $ quote $ deftrait ThreeVector3Host (requires VectorCoordinatesHost)
            .applyQuaternion $ Fn Self JsObject $ -> Self
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'VRButtonHost $ %{} 'CodeEntry
          :code $ quote $ deftrait VRButtonHost
            .createButton $ Fn Self quatrefoil.core/RendererXrHost JsObject $ -> JsObject
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'VectorCoordinatesHost $ %{} 'CodeEntry
          :code $ quote $ deftrait VectorCoordinatesHost (:x 'Number) (:y 'Number) (:z 'Number)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :x :y :z
          :schema $ quote Trait
        'ViewerShift $ %{} 'CodeEntry
          :code $ quote $ defunion ViewerShift Number Bool
          :schema $ quote UnionDef
        'WebGLRendererHost $ %{} 'CodeEntry
          :code $ quote $ deftrait WebGLRendererHost (requires RendererXrHost)
            .setClearColor $ Fn Self Number Number $ -> Unit
            .setPixelRatio $ Fn Self Number $ -> Unit
            .setSize $ Fn Self Number Number $ -> Unit
            .setAnimationLoop $ Fn Self
              Fn Number (-> Unit) (:features :io :js-ffi :state)
              -> Unit
            .render $ Fn Self JsObject JsObject $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'WebXRManagerHost $ %{} 'CodeEntry
          :code $ quote $ deftrait WebXRManagerHost (:enabled 'Bool)
            .getController $ Fn quatrefoil.core/WebXRManagerHost Number $ -> quatrefoil.core/Object3DGroupHost
            .getControllerGrip $ Fn quatrefoil.core/WebXRManagerHost Number $ -> quatrefoil.core/Object3DGroupHost
            .getHand $ Fn quatrefoil.core/WebXRManagerHost Number $ -> quatrefoil.core/Object3DGroupHost
            .getSession $ Fn quatrefoil.core/WebXRManagerHost $ -> (JsNullish quatrefoil.core/XRSessionHost)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :enabled
          :schema $ quote Trait
        'XRInputSourceHost $ %{} 'CodeEntry
          :code $ quote $ deftrait XRInputSourceHost (:handedness 'String)
            :gamepad $ JsNullish quatrefoil.core/GamepadHost
          :ffi $ {} (:kind :external-object) (:platform :browser)
          :schema $ quote Trait
        'XRSessionHost $ %{} 'CodeEntry
          :code $ quote $ deftrait XRSessionHost (:inputSources 'JsObject)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'camera-direction-for $ %{} 'CodeEntry
          :code $ quote $ defn camera-direction-for (x y z)
            let
                v $ js-cast (calcit.js/new THREE/Vector3 x y z) ThreeVector3Host
                camera @*global-camera
              if (js-present? camera)
                do
                  .applyQuaternion v $
                    js-cast camera ThreeCameraHost
                    , :quaternion
                  , &unit
                , &unit
              v3 (v :x) (v :y) (v :z)
          :schema $ quote $ Fn Number Number Number (-> quaternion.vector/V3) (:features :js-ffi :state)
        'clear-cache! $ %{} 'CodeEntry
          :code $ quote $ defn clear-cache! () &unit
          :schema $ quote $ Fn (-> Unit)
        'data0 $ %{} 'CodeEntry
          :code $ quote $ def data0
            {} (:v1 0) (:v2 0) (:a 0) (:b 0) (:dx 0) (:dy 0)
          :schema $ quote $ Map Tag Number
        'defcomp $ %{} 'CodeEntry
          :code $ quote $ defmacro defcomp (comp-name params & body)
            ; assert "|expected symbol of comp-name" $ symbol? comp-name
            ; assert "|expected params in list" $ and (list? params) (every? params symbol?)
            if (&list:empty? body)
              quasiquote $ echo "|[Warn] invalid component body for" (quote ~comp-name) (quote ~params)
              quasiquote $ defn ~comp-name (~ params)
                quatrefoil.schema/Component :name (quote ~comp-name) :tree $ Some $ &let () ~@body
          :schema $ quote $ Macro SyntaxSymbol SyntaxList (& Syntax)
            -> $ Definition Fn
        'ffi-object $ %{} 'CodeEntry
          :code $ quote $ defn ffi-object (value) value
          :schema $ quote $ Fn T (-> T) (:generics T) (:features :js-ffi)
        'gamepad-axis-value $ %{} 'CodeEntry
          :code $ quote $ defn gamepad-axis-value (axes index)
            js-number $ .at axes index
          :schema $ quote $ Fn GamepadCollectionHost Number (-> Number) (:features :js-ffi)
        'gamepad-button-value $ %{} 'CodeEntry
          :code $ quote $ defn gamepad-button-value (buttons index)
            let
                btn $ .at buttons index
              if (js-present? btn)
                (js-cast btn 'quatrefoil.core/GamepadButtonHost) :value
                , 0
          :schema $ quote $ Fn GamepadCollectionHost Number (-> Number) (:features :js-ffi)
        'half-pi $ %{} 'CodeEntry
          :code $ quote $ def half-pi (* 0.5 &PI)
          :schema $ quote Number
        'handle-control-events $ %{} 'CodeEntry
          :code $ quote $ defn handle-control-events ()
            start-control-loop! 10 $ fn (elapsed states delta)
              let
                  l-move-raw $ :left-move states
                  r-move-raw $ :right-move states
                  r-delta-raw $ :right-move delta
                  l0 $ refine-strength $ nth l-move-raw 0
                  l1 $ refine-strength $ nth l-move-raw 1
                  r0 $ refine-strength $ nth r-move-raw 0
                  r1 $ refine-strength $ nth r-move-raw 1
                  rd0 $ nth r-delta-raw 0
                  rd1 $ nth r-delta-raw 1
                  r-move $ [] r0 r1
                  r-delta $ [] rd0 rd1
                  left-a? $ :left-a? states
                  right-b? $ :right-b? states
                  left-b? $ :left-b? states
                when (not= 0 l1)
                  move-viewer-by! 0 0 $ negate $ * 0.6 elapsed l1
                when (not= 0 l0)
                  rotate-viewer-by! $ * -0.01 elapsed l0
                when
                  and (not left-a?) (not left-b?)
                    not= ([] 0 0) r-move
                  move-viewer-by! (* 0.4 elapsed r0) (* 0.4 elapsed r1) 0
                when
                  and left-a? $ not= 0 rd1
                  shift-viewer-by! $ * 1 rd1 elapsed
                when
                  and left-a? $ not= 0 rd0
                  rotate-viewer-by! $ * -0.1 rd0 elapsed
                when (and left-b? right-b?)
                  let
                      shift @*viewer-y-shift
                    cond
                        < shift -0.06
                        shift-viewer-by! $ * 2 elapsed
                      (> shift 0.06)
                        shift-viewer-by! $ * -2 elapsed
                      (< (js-number (js/Math.abs shift)) 0.06)
                        shift-viewer-by! false
                      true &unit
                when
                  and left-b? $ or
                    not= r-move $ [] 0 0
                    not= r-delta $ [] 0 0
                  on-control-event r-move r-delta elapsed
                , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'handle-key-event $ %{} 'CodeEntry
          :code $ quote $ defn handle-key-event (event)
            let
                event-host $ js-cast event 'quatrefoil.core/KeyboardEventHost
                key $ event-host :key
                shift? $ event-host :shiftKey
              match key
                |ArrowDown $ if shift?
                  tween-move-camera! $ CameraControl :shift -1
                  tween-move-camera! $ CameraControl :move 0 -2 0
                |ArrowUp $ if shift?
                  tween-move-camera! $ CameraControl :shift 1
                  tween-move-camera! $ CameraControl :move 0 2 0
                |a $ tween-move-camera! $ CameraControl :angle 0.04
                |d $ tween-move-camera! $ CameraControl :angle -0.04
                |b $ tween-move-camera! $ CameraControl :angle 1.653959 (; "|manual value for turn back")
                |w $ &let (a @*viewer-angle)
                  tween-move-camera! $ CameraControl :move
                    &* 4 $ cos a
                    , 0 $ &* -4 (sin a)
                |s $ &let (a @*viewer-angle)
                  tween-move-camera! $ CameraControl :move
                    &* -2 $ cos a
                    , 0 $ &* 2 (sin a)
                |ArrowLeft $ &let
                  a $ &+ @*viewer-angle $ &/ &PI 2
                  tween-move-camera! $ CameraControl :move
                    &* 1 $ cos a
                    , 0 $ &* -1 (sin a)
                |ArrowRight $ &let
                  a $ &- @*viewer-angle $ &/ &PI 2
                  tween-move-camera! $ CameraControl :move
                    &* 1 $ cos a
                    , 0 $ &* -1 (sin a)
                _ &unit
          :schema $ quote $ Fn JsObject (-> Unit) (:features :io :js-ffi :state)
        'hclx $ %{} 'CodeEntry
          :code $ quote $ defn hclx (h c l)
            (js-cast hcl_to_hex (Fn Number Number Number (-> String)))
              , h c l
          :schema $ quote $ Fn Number Number Number (-> String) (:features :js-ffi)
        'hsluvx $ %{} 'CodeEntry
          :doc "|Convert HSLuv to a Three.js numeric color using all three RGB channels."
          :code $ quote $ defn hsluvx (h c l)
            let
                color $ js-cast (calcit.js/new THREE/Color) quatrefoil.core/ThreeColorHost
                conv $ js-cast (calcit.js/new Hsluv) quatrefoil.core/HsluvHost
              calcit.js/set! (conv :hsluv_h) h
              calcit.js/set! (conv :hsluv_s) c
              calcit.js/set! (conv :hsluv_l) l
              .hsluvToRgb conv
              .setRGB color (conv :rgb_r) (conv :rgb_g) (conv :rgb_b)
              .getHex color
          :schema $ quote $ Fn Number Number Number (-> Number) (:features :js-ffi)
        'hslx $ %{} 'CodeEntry
          :doc "|Convert degree/percentage HSL using the original Three.Color algorithm; check host capabilities and the getHex Number result at this boundary."
          :code $ quote $ defn hslx (h s l)
            let
                c $ js-cast (calcit.js/new THREE/Color) 'quatrefoil.core/ThreeColorHost
              .setHSL c (/ h 360) (/ s 100) (/ l 100)
              .getHex c
          :schema $ quote $ Fn Number Number Number (-> Number) (:features :js-ffi)
        'init-controls! $ %{} 'CodeEntry
          :code $ quote $ defn init-controls! ()
            let
                renderer $ js-cast @*global-renderer 'quatrefoil.core/RendererXrHost
                scene $ js-cast @*global-scene 'quatrefoil.core/Object3DGroupHost
                xr $ renderer :xr
                ctrl-0 $ .getController xr 0
                ctrl-1 $ .getController xr 1
                ctrl-grip-0 $ .getControllerGrip xr 0
                ctrl-grip-1 $ .getControllerGrip xr 1
                hand-0 $ .getHand xr 0
                hand-1 $ .getHand xr 1
                controllerModelFactory $ js-cast (calcit.js/new XRControllerModelFactory) 'quatrefoil.core/ControllerModelFactoryHost
                handModelFactory $ js-cast (calcit.js/new XRHandModelFactory) 'quatrefoil.core/HandModelFactoryHost
                vr-button $ js-cast VRButton 'quatrefoil.core/VRButtonHost
                line-geo $ .setFromPoints
                  js-cast (calcit.js/new THREE/BufferGeometry) 'quatrefoil.core/CoreBufferGeometryHost
                  calcit.js/js-array (calcit.js/new THREE/Vector3 0 0 0) (calcit.js/new THREE/Vector3 0 0 -1)
                line $ js-cast (calcit.js/new THREE/Line line-geo) 'quatrefoil.core/Object3DGroupHost
              match (js-ffi.browser/document-body)
                (:some body)
                  js-ffi.browser/append-child! body $ js-ffi.browser/element-host $ .createButton vr-button renderer
                    js-object $ :requiredFeatures $ calcit.js/js-array |hand-tracking
                (:none) &unit
              .add ctrl-grip-0 $ .createControllerModel controllerModelFactory ctrl-grip-0
              .add ctrl-grip-1 $ .createControllerModel controllerModelFactory ctrl-grip-1
              .add hand-0 $ .createHandModel handModelFactory hand-0
              .add hand-1 $ .createHandModel handModelFactory hand-1
              .add scene ctrl-0
              .add scene ctrl-1
              .add scene ctrl-grip-0
              .add scene ctrl-grip-1
              .add scene hand-0
              .add scene hand-1
              calcit.js/set! (line :name) |line
              calcit.js/set!
                  line :scale
                  , :z
                , 5
              .add ctrl-0 $ .clone line
              .add ctrl-1 $ .clone line
              listen-on-controller! ctrl-0
              listen-on-controller! ctrl-1
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'init-renderer! $ %{} 'CodeEntry
          :code $ quote $ defn init-renderer! (canvas-el options)
            .init $ js-cast RectAreaLightUniformsLib $ quote quatrefoil.core/RectAreaLightUniformsLibHost
            let
                renderer $ calcit.js/new THREE/WebGLRenderer $ js-object (:canvas canvas-el) (:antialias true)
                renderer-host $ js-cast renderer $ quote quatrefoil.core/WebGLRendererHost
                win $ quatrefoil.util.core/window-metrics
              reset! *global-renderer renderer
              calcit.js/set!
                  renderer-host :xr
                  , :enabled
                , true
              match (get options :background)
                (:some bg)
                  match bg
                    (Number color) (.setClearColor renderer-host color 1)
                    _ &unit
                (:none) &unit
              .setPixelRatio renderer-host $ win :devicePixelRatio
              .setSize renderer-host (win :innerWidth) (win :innerHeight)
              .setAnimationLoop renderer-host $ fn (t)
                let
                    t0 $ js-number t
                    prev-t @*global-time
                    cur-renderer @*global-renderer
                    cur-camera @*global-camera
                  reset! *global-time t0
                  if (js-present? cur-renderer)
                    let
                        cur-renderer-host $ js-cast cur-renderer $ quote quatrefoil.core/WebGLRendererHost
                        maybe-session $ .getSession $ cur-renderer-host :xr
                      if (js-present? maybe-session)
                        let
                            p0 $ xr-input-source-at maybe-session 0
                            p1 $ xr-input-source-at maybe-session 1
                            d $ foldl
                              []
                                if (js-present? p0) (read-input p0) None
                                if (js-present? p1) (read-input p1) None
                              assert-type ([])
                                List $ Tuple Tag quatrefoil.schema/GamepadEventInfo
                              fn (acc item)
                                match item
                                  (:some pair) (append acc pair)
                                  (:none) acc
                          match (first d)
                            (:some pair)
                              let[] (_hand payload) pair $ on-gamepad-event payload $ * 0.001 (- t0 prev-t)
                            (:none) &unit
                        , &unit
                      if (js-present? cur-camera)
                        do
                          .updateProjectionMatrix $ js-cast cur-camera $ quote quatrefoil.core/PerspectiveCameraHost
                          .render cur-renderer-host @*global-scene cur-camera
                        , &unit
                    , &unit
                , &unit
              js-ffi.browser/element-add-event-listener! (js-ffi.browser/element-host canvas-el) |click $ fn (event) (on-canvas-click event)
              js-ffi.browser/add-event-listener! |resize $ fn (event)
                let
                    cur-camera @*global-camera
                    cur-renderer @*global-renderer
                    w0 $ quatrefoil.util.core/window-metrics
                    w $ w0 :innerWidth
                    h $ w0 :innerHeight
                  js/console.log |resize w h
                  if (js-present? cur-camera)
                    if (js-present? cur-renderer)
                      let
                          cam-host $ js-cast cur-camera $ quote quatrefoil.core/PerspectiveCameraHost
                          ren-host $ js-cast cur-renderer $ quote quatrefoil.core/WebGLRendererHost
                        calcit.js/set! (cam-host :aspect) (/ w h)
                        .setSize ren-host w h
                        .updateProjectionMatrix cam-host
                        .render ren-host @*global-scene cur-camera
                      , &unit
                    , &unit
                , &unit
              , &unit
          :schema $ quote $ Fn JsObject (Map Tag quatrefoil.schema/PropValue) (-> Unit) (:features :io :js-ffi :state)
        'js-number $ %{} 'CodeEntry
          :code $ quote $ defn js-number (value)
            quatrefoil.util.core/require-decoded $ try-decode-map-as value 'Number
          :schema $ quote $ Fn Input (-> Number) (:generics Input) (:features :js-ffi)
        'listen-on-controller! $ %{} 'CodeEntry
          :code $ quote $ defn listen-on-controller! (controller)
            let
                controller-host $ js-cast controller $ quote quatrefoil.core/ControllerRayHost
                raycaster $ js-cast (calcit.js/new THREE/Raycaster) (quote quatrefoil.core/ControllerRaycasterHost)
              .addEventListener controller-host |selectstart $ fn (event)
                fn-type $ Fn JsObject (-> Unit) (:features :io :js-ffi :state)
                .setFromXRController raycaster controller-host
                let
                    objects $ let
                        children $ calcit.js/js-array
                        children-host $ js-cast children CoreJsArrayHost
                        collect! $ fn (x)
                          fn-type $ Fn JsObject (-> Unit) (:features :io :js-ffi :state)
                          .push children-host x
                          , &unit
                      collect-children @*global-scene collect!
                      , children
                    intersects $ .filter (.intersectObjects raycaster objects) quatrefoil.dsl.object3d-dom/interactive-hit?
                    target $ .at intersects 0
                  if (js-present? target)
                    call-event-on-target! target $ js-cast event $ quote js-ffi.browser/EventHost
                    , &unit
                , &unit
              , &unit
          :schema $ quote $ Fn Object3DGroupHost (-> Unit) (:features :io :js-ffi :state)
        'move-viewer-by! $ %{} 'CodeEntry
          :code $ quote $ defn move-viewer-by! (x0 y0 z0)
            let
                camera @*global-camera
                renderer @*global-renderer
              if (js-present? camera)
                if (js-present? renderer)
                  let
                      camera-host $ js-cast camera $ quote quatrefoil.core/ThreeCameraHost
                      position $ camera-host :position
                    match (to-viewer-axis x0 y0 z0)
                      (:v3 dx dy dz)
                        let
                            x $ &+ (position :x) dx
                            y $ &+ (position :y) dy
                            z $ &+ (position :z) dz
                          calcit.js/set! (position :x) x
                          calcit.js/set! (position :y) y
                          calcit.js/set! (position :z) z
                          .lookAt camera-host $ new-lookat-point
                          .render
                            js-cast renderer $ quote quatrefoil.core/WebGLRendererHost
                            , @*global-scene camera
                          , &unit
                  , &unit
                , &unit
            , &unit
          :schema $ quote $ Fn Number Number Number (-> Unit) (:features :js-ffi :state)
        'new-lookat-point $ %{} 'CodeEntry
          :code $ quote $ defn new-lookat-point ()
            let
                camera @*global-camera
                position $
                  js-cast camera 'quatrefoil.core/CameraPositionHost
                  , :position
                x2 $ &+ (position :x)
                  &* 4 $ cos @*viewer-angle
                y2 $ &+ (position :y) (&* 0.2 @*viewer-y-shift)
                z2 $ &+ (position :z)
                  &* -4 $ sin @*viewer-angle
              calcit.js/new THREE/Vector3 x2 y2 z2
          :schema $ quote $ Fn (-> JsObject) (:features :js-ffi :state)
        'read-input $ %{} 'CodeEntry
          :code $ quote $ defn read-input (p0)
            let
                input-source $ js-cast p0 $ quote quatrefoil.core/XRInputSourceHost
                maybe-gamepad $ input-source :gamepad
                renderer @*global-renderer
              if (js-present? maybe-gamepad)
                if (js-present? renderer)
                  let
                      axes $ maybe-gamepad :axes
                      buttons $ maybe-gamepad :buttons
                    if
                      > (buttons :length) 5
                      let
                          data $ {}
                            :v1 $ gamepad-button-value buttons 0
                            :v2 $ gamepad-button-value buttons 1
                            :a $ gamepad-button-value buttons 4
                            :b $ gamepad-button-value buttons 5
                            :dx $ gamepad-axis-value axes 2
                            :dy $ gamepad-axis-value axes 3
                          controller $ js-cast
                            .getController
                                js-cast renderer $ quote quatrefoil.core/RendererXrHost
                                , :xr
                              , 0
                            quote quatrefoil.core/ControllerRayHost
                          rot $ controller :rotation
                          rotation $ v3 (rot :x) (rot :y) (rot :z)
                        if (not= data data0)
                          Some $ []
                            let
                                handedness $ input-source :handedness
                              match handedness (|left :left) (|right :right) (|none :none)
                                _ $ raise $ str "|[quatrefoil] unknown XR handedness: " handedness
                            quatrefoil.schema/GamepadEventInfo :v1 (gamepad-button-value buttons 0) :v2 (gamepad-button-value buttons 1) :a
                              > (gamepad-button-value buttons 4) 0.5
                              , :b
                                > (gamepad-button-value buttons 5) 0.5
                                , :dx (gamepad-axis-value axes 2) :dy (gamepad-axis-value axes 3) :rotation rotation :forward (camera-direction-for 0 0 -1) :upward (camera-direction-for 0 1 0) :rightward $ camera-direction-for 1 0 0
                          , None
                      , None
                  , None
                , None
          :schema $ quote $ Fn JsObject
            -> $ Option $ Tuple Tag quatrefoil.schema/GamepadEventInfo
            :features :js-ffi :state
        'refine-strength $ %{} 'CodeEntry
          :code $ quote $ defn refine-strength (x)
            &* x $ sqrt $ js-number
              js/Math.abs $ &* x 0.02
          :schema $ quote $ Fn Number (-> Number) (:features :js-ffi)
        'render-canvas! $ %{} 'CodeEntry
          :code $ quote $ defn render-canvas! (markup dispatch!) (; js/console.log |render markup) (reset! *proxied-dispatch dispatch!)
            if (js-present? @*global-tree)
              let
                  collect! $ fn (x)
                    reset! *tmp-changes $ conj @*tmp-changes x
                    , &unit
                reset! *tmp-changes $ []
                diff-tree @*global-tree markup ([]) collect!
                apply-changes @*tmp-changes
              build-tree ([]) (purify-tree markup)
            reset! *global-tree markup
            ; .!render @*global-renderer @*global-scene @*global-camera
            , &unit
          :schema $ quote $ Fn (JsNullish quatrefoil.schema/RenderTree) (JsNullish quatrefoil.schema/DispatchFn) (-> Unit) (:features :io :js-ffi :state)
        'render-canvas-with-dispatch! $ %{} 'CodeEntry
          :doc "|Render a Component or Shape with separate state and action decoders for Quatrefoil events."
          :code $ quote $ defn render-canvas-with-dispatch! (markup read-state read-action on-event!)
            render-canvas! markup $ fn (op payload)
              fn-type $ Fn quatrefoil.schema/DispatchTarget (JsNullish quatrefoil.schema/StateValue) (-> Unit) (:features :io :js-ffi :state)
              on-event! $ match (quatrefoil.cursor/read-dispatch-target op)
                (List cursor)
                  quatrefoil.cursor/DispatchEvent :states cursor $ read-state payload
                (Tag tag)
                  if (= tag :states)
                    let[] (cursor value) (quatrefoil.cursor/read-state-pair payload)
                      quatrefoil.cursor/DispatchEvent :states cursor $ read-state value
                    quatrefoil.cursor/DispatchEvent :action $ read-action tag payload
          :schema $ quote $ Fn quatrefoil.schema/RenderTree
            Fn (JsNullish quatrefoil.schema/StateValue) (-> S)
            Fn Tag (JsNullish quatrefoil.schema/StateValue) (-> A)
            Fn (quatrefoil.cursor/DispatchEvent S A) (-> Unit) (:features :io :js-ffi :state)
            -> Unit
            :generics S A
            :features :io :js-ffi :state
        'rotate-viewer-by! $ %{} 'CodeEntry
          :code $ quote $ defn rotate-viewer-by! (x) (swap! *viewer-angle &+ x)
            let
                camera @*global-camera
                renderer @*global-renderer
              if (js-present? camera)
                if (js-present? renderer)
                  do
                    .lookAt
                      js-cast camera $ quote quatrefoil.core/ThreeCameraHost
                      new-lookat-point
                    .render
                      js-cast renderer $ quote quatrefoil.core/WebGLRendererHost
                      , @*global-scene camera
                  , &unit
                , &unit
            , &unit
          :schema $ quote $ Fn Number (-> Unit) (:features :js-ffi :state)
        'shift-viewer-by! $ %{} 'CodeEntry
          :code $ quote $ defn shift-viewer-by! (x)
            match x
              (Number amount)
                swap! *viewer-y-shift &+ $ * 2 amount
              (Bool flag)
                if flag &unit $ reset! *viewer-y-shift 0
            let
                camera @*global-camera
                renderer @*global-renderer
              if (js-present? camera)
                if (js-present? renderer)
                  do
                    .lookAt
                      js-cast camera $ quote quatrefoil.core/ThreeCameraHost
                      new-lookat-point
                    .render
                      js-cast renderer $ quote quatrefoil.core/WebGLRendererHost
                      , @*global-scene camera
                  , &unit
                , &unit
            , &unit
          :schema $ quote $ Fn ViewerShift (-> Unit) (:features :js-ffi :state)
        'to-viewer-axis $ %{} 'CodeEntry
          :code $ quote $ defn to-viewer-axis (x y z)
            let
                length $ sqrt $ + (pow x 2) (pow y 2) (pow z 2)
                angle @*viewer-angle
                project-distance 20
                shift @*viewer-y-shift
                v-angle $ js-number $ js/Math.atan (/ shift project-distance)
                from-y $ v3
                  -> y
                    * $ js-number $ js/Math.cos (+ v-angle half-pi)
                    * $ js-number $ js/Math.cos angle
                  -> y $ * $ js-number
                    js/Math.sin $ + v-angle half-pi
                  -> y
                    * $ js-number $ js/Math.cos (+ v-angle half-pi)
                    * $ js-number $ js/Math.sin angle
                    negate
                from-x $ v3
                  -> x $ * $ js-number
                    js/Math.cos $ - angle half-pi
                  , 0 $ -> x
                    * $ js-number $ js/Math.sin (- angle half-pi)
                    negate
                from-z $ v3
                  -> z (negate)
                    * $ js-number $ js/Math.cos v-angle
                    * $ js-number $ js/Math.cos angle
                  -> z (negate)
                    * $ js-number $ js/Math.sin v-angle
                  -> z (negate)
                    * $ js-number $ js/Math.cos v-angle
                    * $ js-number $ js/Math.sin angle
                    negate
              -> from-x (&v+ from-y) (&v+ from-z)
          :schema $ quote $ Fn Number Number Number (-> quaternion.vector/V3) (:features :js-ffi :state)
        'tween-call $ %{} 'CodeEntry
          :code $ quote $ defn tween-call (n d f)
            &doseq
              i $ range 1 n
              js/setTimeout
                fn () $ f i
                * d i
          :schema $ quote $ Fn Number Number
            Fn Number (-> R) (:features :io :js-ffi :state)
            -> Unit
            :generics R
            :features :io :js-ffi :state
        'tween-move-camera! $ %{} 'CodeEntry
          :code $ quote $ defn tween-move-camera! (control)
            let
                camera @*global-camera
                renderer @*global-renderer
              if (js-present? camera)
                if (js-present? renderer)
                  let
                      camera-host $ js-cast camera $ quote quatrefoil.core/ThreeCameraHost
                      renderer-host $ js-cast renderer $ quote quatrefoil.core/WebGLRendererHost
                    match control
                      (:shift shift)
                        tween-call 20 5 $ fn (i)
                          swap! *viewer-y-shift &+ $ / shift 10
                          .lookAt camera-host $ new-lookat-point
                          .render renderer-host @*global-scene camera
                          , &unit
                      (:angle angle)
                        tween-call 20 5 $ fn (i)
                          swap! *viewer-angle &+ $ / angle 10
                          .lookAt camera-host $ new-lookat-point
                          .render renderer-host @*global-scene camera
                          , &unit
                      (:move dx dy dz)
                        tween-call 20 5 $ fn (i)
                          let
                              position $ camera-host :position
                              x $ &+ (position :x) (/ dx 10)
                              y $ &+ (position :y) (/ dy 10)
                              z $ &+ (position :z) (/ dz 10)
                            calcit.js/set! (position :x) x
                            calcit.js/set! (position :y) y
                            calcit.js/set! (position :z) z
                            .lookAt camera-host $ new-lookat-point
                            .render renderer-host @*global-scene camera
                          , &unit
                  , &unit
                , &unit
            , &unit
          :schema $ quote $ Fn CameraControl (-> Unit) (:features :io :js-ffi :state)
        'xr-input-source-at $ %{} 'CodeEntry
          :code $ quote $ defn xr-input-source-at (session index)
            .at
              js-cast
                js/Array.from $ session :inputSources
                , 'quatrefoil.dsl.object3d-dom/JsArrayHost
              , index
          :schema $ quote $ Fn XRSessionHost Number
            -> $ JsNullish JsObject
            :features :js-ffi
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.core $ :require
          quatrefoil.dsl.diff :refer $ diff-tree
          quatrefoil.dsl.object3d-dom :refer $ build-tree on-canvas-click on-control-event call-event-on-target! on-gamepad-event
          quatrefoil.util.core :refer $ purify-tree collect-children
          quatrefoil.dsl.patch :refer $ apply-changes
          quatrefoil.schema :refer $ Component
          |three :as THREE
          quatrefoil.globals :refer $ *global-tree *global-camera *global-renderer *global-time *global-composer *global-scene *proxied-dispatch *viewer-angle *viewer-y-shift
          |three/examples/jsm/lights/RectAreaLightUniformsLib :refer $ RectAreaLightUniformsLib
          |three/examples/jsm/postprocessing/EffectComposer :refer $ EffectComposer
          |three/examples/jsm/postprocessing/RenderPass :refer $ RenderPass
          |three/addons/webxr/XRControllerModelFactory.js :refer $ XRControllerModelFactory
          |three/addons/webxr/XRHandModelFactory.js :refer $ XRHandModelFactory
          touch-control.core :refer $ render-control! control-states start-control-loop! clear-control-loop!
          quaternion.complex :refer $ &c* &c+
          quaternion.vector :refer $ &v+ v3
          |hsluv :refer $ Hsluv
          |three/addons/webxr/VRButton.js :refer $ VRButton
          |@quatrefoil/utils :refer $ hcl_to_hex
    'quatrefoil.cursor $ %{} 'FileEntry
      :defs $ {}
        'DispatchEvent $ %{} 'CodeEntry
          :doc "|A decoded cursor state update or a decoded application action."
          :code $ quote $ defenum DispatchEvent (:generics S A)
            :states (List Tag) S
            :action A
          :schema $ quote EnumDef
        'DispatchTarget $ %{} 'CodeEntry
          :code $ quote $ deftype DispatchTarget quatrefoil.schema/DispatchTarget
          :schema $ quote UnionDef
        'assoc-state-path $ %{} 'CodeEntry
          :code $ quote $ defn assoc-state-path (states path value)
            match (first path)
              (:none) states
              (:some k)
                let
                    tail $ rest path
                  if (empty? tail) (assoc states k value)
                    let
                        child $ match (get states k)
                          (:some raw)
                            if (js-present? raw)
                              match raw
                                (Map m) m
                                _ $ {}
                              {}
                          (:none) ({})
                      assoc states k $ assoc-state-path child tail value
          :schema $ quote $ Fn quatrefoil.schema/StateMap (List Tag) (JsNullish quatrefoil.schema/StateValue) (-> quatrefoil.schema/StateMap) (:features :js-ffi)
        'read-dispatch-target $ %{} 'CodeEntry
          :code $ quote $ defn read-dispatch-target (raw)
            quatrefoil.util.core/require-decoded $ try-decode-map-as raw quatrefoil.schema/DispatchTarget
          :schema $ quote $ Fn T (-> quatrefoil.schema/DispatchTarget) (:generics T)
        'read-state-pair $ %{} 'CodeEntry
          :doc "|Decode the legacy cursor and value pair, retaining a present nil value."
          :code $ quote $ defn read-state-pair (pair)
            if (js-present? pair)
              match pair
                (List data)
                  let
                      cursor $ match (nth data 0)
                        (:some raw-cursor)
                          if (js-present? raw-cursor)
                            match raw-cursor
                              (List items)
                                map items $ fn (item)
                                  if (js-present? item)
                                    match item
                                      (Tag k) k
                                      _ $ raise "|cursor item must be a tag"
                                    raise "|cursor item cannot be nil"
                              _ $ raise "|cursor must be a list"
                            []
                        (:none) ([])
                    match (nth data 1)
                      (:some value) ([] cursor value)
                      (:none) (raise "|read-state-pair expects a value at index 1")
                _ $ raise "|read-state-pair expects a pair list"
              raise "|read-state-pair expects a pair list, got nil"
          :schema $ quote $ Fn (JsNullish quatrefoil.schema/StateValue)
            -> $ Tuple (List Tag) (JsNullish quatrefoil.schema/StateValue)
            :features :js-ffi
        'update-states $ %{} 'CodeEntry
          :code $ quote $ defn update-states (store pair)
            let[] (cursor new-state) (read-state-pair pair)
              let
                  states $ match (get store :states)
                    (:some raw)
                      if (js-present? raw)
                        match raw
                          (Map m) m
                          _ $ {}
                        {}
                    (:none) ({})
                assoc store :states $ assoc-state-path states
                  concat cursor $ [] :data
                  , new-state
          :schema $ quote $ Fn quatrefoil.schema/StateMap (JsNullish quatrefoil.schema/StateValue) (-> quatrefoil.schema/StateMap) (:features :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.cursor
    'quatrefoil.dsl.diff $ %{} 'FileEntry
      :defs $ {}
        'KeySelector $ %{} 'CodeEntry
          :code $ quote $ defunion KeySelector (Set quatrefoil.schema/StateKey) (List quatrefoil.schema/StateKey)
          :schema $ quote UnionDef
        'decode-material-map $ %{} 'CodeEntry
          :code $ quote $ defn decode-material-map (value)
            match
              try-decode-map-as value $ quote Unit
              (:ok _)
                assert-type ({}) (Map Tag quatrefoil.schema/MaterialValue)
              (:err _)
                quatrefoil.util.core/require-decoded $ try-decode-map-as value $ Map Tag quatrefoil.schema/MaterialValue
          :schema $ quote $ Fn T
            -> $ Map Tag quatrefoil.schema/MaterialValue
            :generics T
            :open :decode
        'decode-tag-map $ %{} 'CodeEntry
          :code $ quote $ defn decode-tag-map (value) value
          :schema $ quote $ Fn (Map Tag V)
            -> $ Map Tag V
            :generics V
        'diff-children $ %{} 'CodeEntry
          :code $ quote $ defn diff-children (prev-children children coord collect!)
            let
                prev-keys $ keys prev-children
                curr-keys $ keys children
                removed-keys $ difference prev-keys curr-keys
                added-children $ -> (difference curr-keys prev-keys)
                  map $ fn (key)
                    fn-type $ Fn Number $ ->
                      Tuple Number $ JsNullish quatrefoil.schema/Shape
                    match (get children key)
                      (:some child)
                        [] key $ purify-tree child
                      (:none)
                        [] key $ quatrefoil.globals/empty-nullish
                common-keys $ intersection prev-keys curr-keys
              if
                not $ empty? removed-keys
                collect! $ quatrefoil.schema/ScenePatch :coord coord :change $ quatrefoil.schema/SceneChange :remove-children removed-keys
              if
                not $ empty? added-children
                collect! $ quatrefoil.schema/ScenePatch :coord coord :change $ quatrefoil.schema/SceneChange :add-children added-children
              &doseq (k common-keys)
                let
                    k0 $ assert-type k Number
                  match (get prev-children k0)
                    (:some prev-child)
                      match (get children k0)
                        (:some child)
                          if
                            not $ identical? prev-child child
                            diff-tree prev-child child (conj coord k0) collect!
                        (:none) &unit
                    (:none) &unit
          :schema $ quote $ Fn (Map Number quatrefoil.schema/RenderTree) (Map Number quatrefoil.schema/RenderTree) (List Number)
            Fn quatrefoil.schema/ScenePatch $ -> Unit
            -> Unit
            :features :js-ffi
        'diff-events $ %{} 'CodeEntry
          :code $ quote $ defn diff-events (prev-events events coord collect!)
            let
                prev-event-names $ keys prev-events
                event-names $ keys events
                added-events $ difference event-names prev-event-names
                removed-events $ difference prev-event-names event-names
              if
                not $ empty? added-events
                collect! $ quatrefoil.schema/ScenePatch :coord coord :change $ quatrefoil.schema/SceneChange :add-events added-events
              if
                not $ empty? removed-events
                collect! $ quatrefoil.schema/ScenePatch :coord coord :change $ quatrefoil.schema/SceneChange :remove-events removed-events
              , &unit
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/EventHandler) (Map Tag quatrefoil.schema/EventHandler) (List Number)
            Fn quatrefoil.schema/ScenePatch $ -> Unit
            -> Unit
        'diff-material $ %{} 'CodeEntry
          :code $ quote $ defn diff-material (prev-material material coord collect!)
            if
              not $ &= (get prev-material :kind) (get material :kind)
              collect! $ quatrefoil.schema/ScenePatch :coord coord :change $ quatrefoil.schema/SceneChange :replace-material material
              let
                  prev-keys $ keys prev-material
                  curr-keys $ keys material
                  added-material $ filter-map-kv material $ fn (k v)
                    if (contains? prev-material k) (MapEntryDecision :drop) (MapEntryDecision :keep k v)
                  removed-keys $ difference prev-keys curr-keys
                  updated-material $ filter-map-kv material $ fn (k v)
                    match (get prev-material k)
                      (:some prev)
                        if
                          not $ &= prev v
                          MapEntryDecision :keep k v
                          MapEntryDecision :drop
                      (:none) (MapEntryDecision :drop)
                if
                  not $ empty? added-material
                  collect! $ quatrefoil.schema/ScenePatch :coord coord :change $ quatrefoil.schema/SceneChange :add-material added-material
                if
                  not $ empty? removed-keys
                  collect! $ quatrefoil.schema/ScenePatch :coord coord :change $ quatrefoil.schema/SceneChange :remove-material removed-keys
                if
                  not $ empty? updated-material
                  collect! $ quatrefoil.schema/ScenePatch :coord coord :change $ quatrefoil.schema/SceneChange :update-material updated-material
                , &unit
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/MaterialValue) (Map Tag quatrefoil.schema/MaterialValue) (List Number)
            Fn quatrefoil.schema/ScenePatch $ -> Unit
            -> Unit
          :tests $ [] $ %{} 'TestEntry (:name |material-comparison-preserves-equal-and-changed)
            :code $ quote $ let
                *patches $ assert-type
                  ref $ []
                  Ref $ List quatrefoil.schema/ScenePatch
                collect! $ fn (patch)
                  fn-type $ Fn quatrefoil.schema/ScenePatch $ -> Unit
                  swap! *patches conj patch
                  , &unit
                before $ assert-type
                  {} (:kind :basic) (:opacity 0.5) (:visible true)
                  Map Tag quatrefoil.schema/MaterialValue
                same $ assert-type
                  {} (:kind :basic) (:opacity 0.5) (:visible true)
                  Map Tag quatrefoil.schema/MaterialValue
                updated $ assert-type
                  {} (:kind :basic) (:opacity 0.75) (:visible true)
                  Map Tag quatrefoil.schema/MaterialValue
              diff-material before same ([]) collect!
              assert= @*patches $ []
              diff-material before updated ([]) collect!
              assert= @*patches $ [] $ quatrefoil.schema/ScenePatch :coord ([]) :change
                quatrefoil.schema/SceneChange :update-material $ {} $ :opacity 0.75
        'diff-params $ %{} 'CodeEntry
          :code $ quote $ defn diff-params (prev-params params coord collect!) &unit
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (Map Tag quatrefoil.schema/PropValue) (List Number)
            Fn quatrefoil.schema/ScenePatch $ -> Unit
            -> Unit
        'diff-tree $ %{} 'CodeEntry
          :code $ quote $ defn diff-tree (prev-tree tree coord collect!) (; js/console.log |Diffing: coord prev-tree tree)
            if (js-present? prev-tree)
              match prev-tree
                (quatrefoil.schema/Component previous)
                  if (js-present? tree)
                    match tree
                      (quatrefoil.schema/Component current)
                        if
                          = (:name previous) (:name current)
                          recur (quatrefoil.schema/component-tree previous) (quatrefoil.schema/component-tree current) coord collect!
                          collect! $ quatrefoil.schema/ScenePatch :coord coord :change $ quatrefoil.schema/SceneChange :replace-element (purify-tree current)
                      (quatrefoil.schema/Shape _)
                        recur (quatrefoil.schema/component-tree previous) tree coord collect!
                    recur (quatrefoil.schema/component-tree previous) tree coord collect!
                (quatrefoil.schema/Shape prev-shape)
                  if (js-present? tree)
                    match tree
                      (quatrefoil.schema/Component current)
                        recur prev-shape (quatrefoil.schema/component-tree current) coord collect!
                      (quatrefoil.schema/Shape shape)
                        cond
                            not $ &= (:name prev-shape) (:name shape)
                            collect! $ quatrefoil.schema/ScenePatch :coord coord :change $ quatrefoil.schema/SceneChange :replace-element (purify-tree shape)
                          (not (&= (:params prev-shape) (:params shape)))
                            collect! $ quatrefoil.schema/ScenePatch :coord coord :change $ quatrefoil.schema/SceneChange :replace-element (purify-tree shape)
                          true $ do
                            if
                              not $ &= (:position prev-shape) (:position shape)
                              collect! $ quatrefoil.schema/ScenePatch :coord coord :change $ quatrefoil.schema/SceneChange :change-position
                                match (:position shape)
                                  (:some value) value
                                  (:none) ([] 0 0 0)
                            if
                              not $ &= (:rotation prev-shape) (:rotation shape)
                              collect! $ quatrefoil.schema/ScenePatch :coord coord :change $ quatrefoil.schema/SceneChange :change-rotation
                                match (:rotation shape)
                                  (:some value) value
                                  (:none) ([] 0 0 0)
                            if
                              not $ &= (:scale prev-shape) (:scale shape)
                              collect! $ quatrefoil.schema/ScenePatch :coord coord :change $ quatrefoil.schema/SceneChange :change-scale
                                match (:scale shape)
                                  (:some value) value
                                  (:none) ([] 1 1 1)
                            if
                              not $ &= (:attributes prev-shape) (:attributes shape)
                              collect! $ quatrefoil.schema/ScenePatch :coord coord :change $ quatrefoil.schema/SceneChange :change-attributes (:attributes shape)
                            diff-material (:material prev-shape) (:material shape) coord collect!
                            diff-events (:event prev-shape) (:event shape) coord collect!
                            diff-children (:children prev-shape) (:children shape) coord collect!
                    collect! $ quatrefoil.schema/ScenePatch :coord coord :change $ quatrefoil.schema/SceneChange :remove-element
              if (js-present? tree)
                match tree
                  (quatrefoil.schema/Component current)
                    recur prev-tree (quatrefoil.schema/component-tree current) coord collect!
                  (quatrefoil.schema/Shape shape)
                    collect! $ quatrefoil.schema/ScenePatch :coord coord :change $ quatrefoil.schema/SceneChange :add-element shape
                , &unit
          :schema $ quote $ Fn (JsNullish quatrefoil.schema/RenderTree) (JsNullish quatrefoil.schema/RenderTree) (List Number)
            Fn quatrefoil.schema/ScenePatch $ -> Unit
            -> Unit
            :features :js-ffi
          :tests $ [] $ %{} 'TestEntry (:name |same-nested-components-keep-transform-diff)
            :code $ quote $ let
                wrap $ fn (shape)
                  fn-type $ Fn quatrefoil.schema/Shape $ -> quatrefoil.schema/Component
                  quatrefoil.schema/Component :name 'outer :tree $ Some $ quatrefoil.schema/Component :name 'inner :tree (Some shape)
                before $ wrap $ quatrefoil.alias/group ({})
                after $ wrap $ quatrefoil.alias/group
                  {} $ :position $ [] 2 3 4
                *patches $ assert-type
                  ref $ []
                  Ref $ List quatrefoil.schema/ScenePatch
              diff-tree before after ([])
                fn (patch)
                  fn-type $ Fn quatrefoil.schema/ScenePatch $ -> Unit
                  swap! *patches conj patch
                  , &unit
              assert= @*patches $ [] $ quatrefoil.schema/ScenePatch :coord ([]) :change
                quatrefoil.schema/SceneChange :change-position $ [] 2 3 4
        'select-keys $ %{} 'CodeEntry
          :code $ quote $ defn select-keys (m xs)
            let
                keys-list $ match xs
                  (Set s) (.to-list s)
                  (List l) l
              foldl keys-list ({})
                fn (acc x)
                  match (get m x)
                    (:some option-value) (assoc acc x option-value)
                    (:none) acc
          :schema $ quote $ Fn (Map quatrefoil.schema/StateKey V) KeySelector
            -> $ Map quatrefoil.schema/StateKey V
            :generics V
          :tests $ []
            %{} 'TestEntry (:name |selects-present-list-and-set-keys)
              :code $ quote $ let
                  input $ {} (:a 1) (:b false) (:c &unit)
                  expected $ {} (:a 1) (:b false) (:c &unit)
                assert= expected $ quatrefoil.dsl.diff/select-keys input $ [] :c :missing :b :a
                assert= expected $ quatrefoil.dsl.diff/select-keys input $ #{} :a :b :c :missing
                assert= ({})
                  quatrefoil.dsl.diff/select-keys input $ []
              :tags $ #{} :unit
            %{} 'TestEntry (:name |preserves-map-values)
              :code $ quote $ let
                  selected $ select-keys
                    {} (1 |Ada) (2 |Bo)
                    [] 1 9
                assert= |Ada $ .unwrap $ get selected 1
                assert= None $ get selected 2
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.dsl.diff $ :require
          quatrefoil.util.core :refer $ purify-tree
          quatrefoil.schema :refer $ comp? shape?
    'quatrefoil.dsl.object3d-dom $ %{} 'FileEntry
      :defs $ {}
        '*focused-coord $ %{} 'CodeEntry
          :code $ quote $ defref *focused-coord None
          :schema $ quote $ Ref
            Option $ List Number
        'ArrayLengthHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ArrayLengthHost (:length 'Number)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'AxisSetterHost $ %{} 'CodeEntry
          :code $ quote $ deftrait AxisSetterHost
            .set $ Fn AxisSetterHost Number Number Number $ -> AxisSetterHost
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'BufferGeometryHost $ %{} 'CodeEntry
          :code $ quote $ deftrait BufferGeometryHost
            .setFromPoints $ Fn Self JsObject $ -> JsObject
            .setAttribute $ Fn Self String JsObject $ -> Unit
            .setIndex $ Fn Self quatrefoil.dsl.object3d-dom/ArrayLengthHost $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'CurveHost $ %{} 'CodeEntry
          :code $ quote $ deftrait CurveHost
            .getPoints $ Fn CurveHost Number $ -> JsObject
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GeometryAttributeId $ %{} 'CodeEntry
          :code $ quote $ defunion GeometryAttributeId String Tag Symbol Number Bool
          :schema $ quote UnionDef
        'GeometryAttributeWriter $ %{} 'CodeEntry
          :code $ quote $ deftrait GeometryAttributeWriter
            .setAttribute $ Fn Self String JsObject $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GeometryIndexWriter $ %{} 'CodeEntry
          :code $ quote $ deftrait GeometryIndexWriter
            .setIndex $ Fn Self quatrefoil.dsl.object3d-dom/ArrayLengthHost $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'GeometryNormalComputer $ %{} 'CodeEntry
          :code $ quote $ deftrait GeometryNormalComputer
            .computeVertexNormals $ Fn GeometryNormalComputer $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'IntersectionHost $ %{} 'CodeEntry
          :code $ quote $ deftrait IntersectionHost (:object 'JsObject)
          :ffi $ {} (:kind :external-object) (:platform :browser)
          :schema $ quote Trait
        'JsArrayHost $ %{} 'CodeEntry
          :code $ quote $ deftrait JsArrayHost
            .push $ Fn Self JsObject $ -> Number
            .at $ Fn Self Number $ -> (JsNullish JsObject)
            .filter $ Fn Self
              Fn JsObject Number Self (-> Bool) (:features :js-ffi)
              -> Self
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'LightShadowHost $ %{} 'CodeEntry
          :code $ quote $ deftrait LightShadowHost (:bias 'Number)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :bias
          :schema $ quote Trait
        'MaterialSideHost $ %{} 'CodeEntry
          :code $ quote $ deftrait MaterialSideHost (:side 'Number)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :side
          :schema $ quote Trait
        'MeshLineGeometryHost $ %{} 'CodeEntry
          :code $ quote $ deftrait MeshLineGeometryHost
            .setPoints $ Fn Self JsObject $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'MeshRaycastHost $ %{} 'CodeEntry
          :code $ quote $ deftrait MeshRaycastHost
            :raycast $ Fn JsObject quatrefoil.dsl.object3d-dom/JsArrayHost $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :raycast
          :schema $ quote Trait
        'ObjectMetadataHost $ %{} 'CodeEntry
          :doc "|Optional application-owned fields on arbitrary Three.js objects. Values may be absent on imported or ordinary meshes; use the lexical read adapter rather than js-cast presence checks. Coordinate contents must still be decoded before application use."
          :code $ quote $ deftrait ObjectMetadataHost
            :coord $ JsNullish $ List Number
            :event $ JsNullish $ Map Tag quatrefoil.schema/EventHandler
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :coord :event
          :schema $ quote Trait
        'PointsGeometryHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PointsGeometryHost
            .setFromPoints $ Fn PointsGeometryHost JsObject $ -> JsObject
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'RaycasterHost $ %{} 'CodeEntry
          :code $ quote $ deftrait RaycasterHost
            .setFromCamera $ Fn Self JsObject JsObject $ -> Unit
            .intersectObjects $ Fn Self JsObject $ -> quatrefoil.dsl.object3d-dom/JsArrayHost
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'ShadowFlagsHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ShadowFlagsHost (:castShadow 'Bool) (:receiveShadow 'Bool)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :castShadow :receiveShadow
          :schema $ quote Trait
        'ShadowLightHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ShadowLightHost (requires ShadowFlagsHost) (:shadow 'quatrefoil.dsl.object3d-dom/LightShadowHost)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'Shape2DHost $ %{} 'CodeEntry
          :code $ quote $ deftrait Shape2DHost
            .moveTo $ Fn Self Number Number $ -> Unit
            .lineTo $ Fn Self Number Number $ -> Unit
            .quadraticCurveTo $ Fn Self Number Number Number Number $ -> Unit
            .bezierCurveTo $ Fn Self Number Number Number Number Number Number $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'TextOptionsHost $ %{} 'CodeEntry
          :code $ quote $ deftrait TextOptionsHost (:font JsObject)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :font
          :schema $ quote Trait
        'ThreeObjectHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ThreeObjectHost
            .add $ Fn Self JsObject $ -> Unit
            .lookAt $ Fn Self Number Number Number $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'TransformHost $ %{} 'CodeEntry
          :code $ quote $ deftrait TransformHost (:position 'AxisSetterHost) (:rotation 'AxisSetterHost) (:scale 'AxisSetterHost)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'TreeChildrenHost $ %{} 'CodeEntry
          :code $ quote $ deftrait TreeChildrenHost
            .add-by! $ Fn Self Number ThreeObjectHost $ -> Unit
            .remove-by! $ Fn Self Number $ -> Unit
            .replace-by! $ Fn Self Number ThreeObjectHost $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} (:add-by! |addBy) (:remove-by! |removeBy) (:replace-by! |replaceBy)
          :schema $ quote Trait
        'build-tree $ %{} 'CodeEntry
          :code $ quote $ defn build-tree (coord tree)
            if (js-present? tree)
              match tree
                (quatrefoil.schema/Component component)
                  recur coord $ quatrefoil.schema/component-tree component
                (quatrefoil.schema/Shape shape)
                  let
                      object3d $ create-shape
                        assoc shape :children $ {}
                        , coord
                      children $ -> (:children shape) &map:to-list $ map
                        fn (entry)
                          fn-type $ Fn (Tuple Number quatrefoil.schema/RenderTree)
                            -> $ Tuple Number JsObject
                            :features :js-ffi :state
                          let[] (child-key child) entry $ [] child-key $ build-tree (conj coord child-key) child
                    &doseq (entry children)
                      let[] (child-key child) entry $ .add-by! (js-cast object3d quatrefoil.dsl.object3d-dom/TreeChildrenHost) child-key $ three-object child
                    , object3d
              calcit.js/new THREE/Object3D
          :schema $ quote $ Fn (List Number) (JsNullish quatrefoil.schema/RenderTree) (-> JsObject) (:features :js-ffi :state)
        'call-event-on-target! $ %{} 'CodeEntry
          :code $ quote $ defn call-event-on-target! (maybe-target event)
            match (hit-coordinate maybe-target)
              (:some coord)
                let
                    element-tree @*global-tree
                    target-el $ find-element element-tree coord
                  if (js-present? target-el)
                    match
                      get (:event target-el) :click
                      (:some handler)
                        let
                            d! @*proxied-dispatch
                          if (js-present? d!)
                            match handler
                              (:click f) (f event d!)
                              _ &unit
                            , &unit
                      (:none) (println "|no handler" coord)
                    , &unit
                  reset! *focused-coord $ Some coord
              (:none)
                do (reset! *focused-coord None) (eprintln "|lose focus")
            , &unit
          :schema $ quote $ Fn JsObject js-ffi.browser/EventHost (-> Unit) (:features :io :js-ffi :state)
        'configure-light-shadow! $ %{} 'CodeEntry
          :code $ quote $ defn configure-light-shadow! (object3d bias)
            let
                light $ js-cast object3d 'quatrefoil.dsl.object3d-dom/ShadowLightHost
              calcit.js/set! (light :castShadow) true
              calcit.js/set!
                  light :shadow
                  , :bias
                , bias
              , &unit
          :schema $ quote $ Fn JsObject Number (-> Unit) (:features :js-ffi)
        'create-ambient-light $ %{} 'CodeEntry
          :code $ quote $ defn create-ambient-light (params position)
            let
                color $ quatrefoil.util.core/prop-number-or params :color 0xffffff
                intensity $ quatrefoil.util.core/prop-number-or params :intensity 1
                object3d $ calcit.js/new THREE/AmbientLight color intensity
              set-position! object3d position
              , object3d
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (Option quatrefoil.schema/Vec3Value) (-> JsObject) (:features :js-ffi)
        'create-box-element $ %{} 'CodeEntry
          :code $ quote $ defn create-box-element (params position rotation scale material event coord)
            let
                geometry $ calcit.js/new THREE/BoxGeometry (quatrefoil.util.core/prop-number-or params :width 1) (quatrefoil.util.core/prop-number-or params :height 1) (quatrefoil.util.core/prop-number-or params :depth 1)
                object3d $ calcit.js/new THREE/Mesh geometry $ create-material material
                metadata-object $ js-cast object3d $ quote quatrefoil.dsl.object3d-dom/ObjectMetadataHost
              set-position! object3d position
              set-rotation! object3d rotation
              set-scale! object3d scale
              enable-shadows! object3d
              calcit.js/set! (metadata-object :coord) coord
              calcit.js/set! (metadata-object :event) event
              , object3d
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (Option quatrefoil.schema/Vec3Value)
            Option $ List Number
            Option quatrefoil.schema/Vec3Value
            Map Tag quatrefoil.schema/MaterialValue
            Map Tag quatrefoil.schema/EventHandler
            List Number
            -> JsObject
            :features :js-ffi
        'create-buffer-object-element $ %{} 'CodeEntry
          :code $ quote $ defn create-buffer-object-element (params position rotation scale material)
            let
                vertices $ calcit.js/new js/Float32Array $ calcit.js/to-js-data
                  quatrefoil.util.core/prop-numbers-or params :vertices $ []
                  {} $ :js-array true
                indices $ js-cast
                  calcit.js/to-js-data
                    quatrefoil.util.core/prop-numbers-or params :indices $ []
                    {} $ :js-array true
                  quote quatrefoil.dsl.object3d-dom/ArrayLengthHost
                geometry $ calcit.js/new THREE/BufferGeometry
                object3d $ do
                  geometry-set-attribute! geometry |position $ calcit.js/new THREE/BufferAttribute vertices 3
                  if
                    > (indices :length) 0
                    geometry-set-index! geometry indices
                  geometry-compute-normals! geometry
                  calcit.js/new THREE/Mesh geometry $ create-material material
              enable-shadows! object3d
              set-position! object3d position
              set-rotation! object3d rotation
              set-scale! object3d scale
              , object3d
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (Option quatrefoil.schema/Vec3Value)
            Option $ List Number
            Option quatrefoil.schema/Vec3Value
            Map Tag quatrefoil.schema/MaterialValue
            -> JsObject
            :features :js-ffi
        'create-directional-light $ %{} 'CodeEntry
          :code $ quote $ defn create-directional-light (params position)
            let
                color $ quatrefoil.util.core/prop-number-or params :color 0xffffff
                intensity $ quatrefoil.util.core/prop-number-or params :intensity 1
                object3d $ calcit.js/new THREE/DirectionalLight color intensity
              configure-light-shadow! object3d -0.0005
              set-position! object3d position
              js/console.log "|directional light:" object3d
              , object3d
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (Option quatrefoil.schema/Vec3Value) (-> JsObject) (:features :js-ffi)
        'create-group-element $ %{} 'CodeEntry
          :code $ quote $ defn create-group-element (params position rotation scale)
            let
                object3d $ calcit.js/new THREE/Group
              set-position! object3d position
              set-rotation! object3d rotation
              set-scale! object3d scale
              , object3d
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (Option quatrefoil.schema/Vec3Value)
            Option $ List Number
            Option quatrefoil.schema/Vec3Value
            -> JsObject
            :features :js-ffi
        'create-line-element $ %{} 'CodeEntry
          :code $ quote $ defn create-line-element (params position rotation scale material)
            let
                points $ &let
                  ps $ calcit.js/js-array
                  &doseq
                    p $ prop-points-list params :points
                    push-array! ps $ vector3-from-list p
                  , ps
                geometry $ geometry-set-from-points (calcit.js/new THREE/BufferGeometry) points
                object3d $ calcit.js/new THREE/Line geometry $ create-material material
              set-position! object3d position
              set-rotation! object3d rotation
              set-scale! object3d scale
              , object3d
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (Option quatrefoil.schema/Vec3Value)
            Option $ List Number
            Option quatrefoil.schema/Vec3Value
            Map Tag quatrefoil.schema/MaterialValue
            -> JsObject
            :features :js-ffi
        'create-line-segments-element $ %{} 'CodeEntry
          :code $ quote $ defn create-line-segments-element (params position rotation scale material)
            let
                points $ &let
                  ps $ calcit.js/js-array
                  if
                    .some? $ get params :segments
                    &doseq
                      segment $ prop-segments-list params :segments
                      match (nth segment 0)
                        (:some p0)
                          match (nth segment 1)
                            (:some p1)
                              do
                                push-array! ps $ vector3-from-list p0
                                push-array! ps $ vector3-from-list p1
                                , &unit
                            (:none) &unit
                        (:none) &unit
                    &doseq
                      p $ prop-points-list params :points
                      push-array! ps $ vector3-from-list p
                  , ps
                geometry $ geometry-set-from-points (calcit.js/new THREE/BufferGeometry) points
                object3d $ calcit.js/new THREE/LineSegments geometry $ create-material material
              set-position! object3d position
              set-rotation! object3d rotation
              set-scale! object3d scale
              , object3d
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (Option quatrefoil.schema/Vec3Value)
            Option $ List Number
            Option quatrefoil.schema/Vec3Value
            Map Tag quatrefoil.schema/MaterialValue
            -> JsObject
            :features :js-ffi
        'create-material $ %{} 'CodeEntry
          :code $ quote $ defn create-material (material)
            &let
              kind $ match (get material :kind)
                (:some v)
                  match v
                    (Tag t) t
                    _ :unknown
                (:none) :unknown
              &let
                m $ match kind
                  :line-basic $ calcit.js/new THREE/LineBasicMaterial $ calcit.js/to-js-data (dissoc material :kind)
                  :line-dashed $ calcit.js/new THREE/LineDashedMaterial $ calcit.js/to-js-data (dissoc material :kind)
                  :mesh-basic $ calcit.js/new THREE/MeshBasicMaterial $ calcit.js/to-js-data (dissoc material :kind)
                  :mesh-lambert $ calcit.js/new THREE/MeshLambertMaterial $ calcit.js/to-js-data (dissoc material :kind)
                  :mesh-standard $ calcit.js/new THREE/MeshStandardMaterial $ calcit.js/to-js-data (dissoc material :kind)
                  :mesh-line $ calcit.js/new MeshLineMaterial $ calcit.js/to-js-data (dissoc material :kind)
                  :raw-shader $ calcit.js/new THREE/RawShaderMaterial $ calcit.js/to-js-data (dissoc material :kind)
                  _ $ do (js/console.warn "|Unknown material:" material)
                    calcit.js/new THREE/LineBasicMaterial $ calcit.js/to-js-data $ dissoc material :kind
                calcit.js/set!
                    js-cast m $ quote quatrefoil.dsl.object3d-dom/MaterialSideHost
                    , :side
                  quatrefoil.util.core/require-decoded $ try-decode-map-as THREE/DoubleSide $ quote Number
                , m
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/MaterialValue) (-> JsObject) (:features :js-ffi)
        'create-mesh-line-element $ %{} 'CodeEntry
          :code $ quote $ defn create-mesh-line-element (params position rotation scale material)
            let
                points $ &let
                  ps $ calcit.js/js-array
                  &doseq
                    p $ prop-points-list params :points
                    push-array! ps $ vector3-from-list p
                  , ps
                geometry $ let
                    g $ calcit.js/new MeshLineGeometry
                  mesh-line-set-points! g points
                  , g
                object3d $ calcit.js/new THREE/Mesh geometry $ create-material material
              set-position! object3d position
              set-rotation! object3d rotation
              set-scale! object3d scale
              calcit.js/set!
                  js-cast object3d $ quote quatrefoil.dsl.object3d-dom/MeshRaycastHost
                  , :raycast
                js-cast raycast $ Fn JsObject quatrefoil.dsl.object3d-dom/JsArrayHost $ -> Unit
              , object3d
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (Option quatrefoil.schema/Vec3Value)
            Option $ List Number
            Option quatrefoil.schema/Vec3Value
            Map Tag quatrefoil.schema/MaterialValue
            -> JsObject
            :features :js-ffi
        'create-parametric-element $ %{} 'CodeEntry
          :doc "|Parametric geometry: :func is called with u, v and the element's :data as an Option, and returns [x y z]; :slices and :stacks default to 10."
          :code $ quote $ defn create-parametric-element (params position rotation scale material)
            let
                default-fn $ fn (a b data)
                  fn-type $ Fn Number Number (Option quatrefoil.schema/PropValue)
                    -> $ List Number
                  [] a b 0
                func $ match (get params :func)
                  (:some v)
                    match v
                      (quatrefoil.schema/CurveFn cf)
                        match cf
                          (:parametric f) f
                          _ default-fn
                      _ default-fn
                  (:none) default-fn
                data $ get params :data
                slices $ quatrefoil.util.core/prop-number-or params :slices 10
                stacks $ quatrefoil.util.core/prop-number-or params :stacks 10
                geometry $ calcit.js/new ParametricGeometry
                  fn (u v target)
                    fn-type $ Fn Number Number JsObject (-> Unit) (:features :js-ffi)
                    let[] (x y z) (func u v data)
                      .set
                        js-cast target $ quote quatrefoil.dsl.object3d-dom/AxisSetterHost
                        , x y z
                      , &unit
                  , slices stacks
                object3d $ calcit.js/new THREE/Mesh geometry $ create-material material
              enable-shadows! object3d
              set-position! object3d position
              set-rotation! object3d rotation
              set-scale! object3d scale
              , object3d
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (Option quatrefoil.schema/Vec3Value)
            Option $ List Number
            Option quatrefoil.schema/Vec3Value
            Map Tag quatrefoil.schema/MaterialValue
            -> JsObject
            :features :js-ffi
        'create-plane-reflector $ %{} 'CodeEntry
          :code $ quote $ defn create-plane-reflector (params position rotation scale)
            let
                win $ quatrefoil.util.core/window-metrics
                dpr $ win :devicePixelRatio
                geometry $ calcit.js/new THREE/PlaneGeometry (quatrefoil.util.core/prop-number-or params :width 80) (quatrefoil.util.core/prop-number-or params :height 80)
                object3d $ calcit.js/new Reflector geometry $ js-object
                  |clipBias $ quatrefoil.util.core/prop-number-or params :clip-bias 0.003
                  |textureWidth $ * (win :innerWidth) dpr
                  |textureHeight $ * (win :innerHeight) dpr
                  |color $ quatrefoil.util.core/prop-string-or params :color |0x7777ff
              set-position! object3d position
              set-rotation! object3d rotation
              set-scale! object3d scale
              , object3d
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (Option quatrefoil.schema/Vec3Value)
            Option $ List Number
            Option quatrefoil.schema/Vec3Value
            -> JsObject
            :features :js-ffi
        'create-point-light $ %{} 'CodeEntry
          :code $ quote $ defn create-point-light (params position)
            let
                color $ quatrefoil.util.core/prop-number-or params :color 0xffffff
                intensity $ quatrefoil.util.core/prop-number-or params :intensity 1
                distance $ quatrefoil.util.core/prop-number-or params :distance 0
                object3d $ calcit.js/new THREE/PointLight color intensity distance
              set-position! object3d position
              configure-light-shadow! object3d -0.005
              , object3d
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (Option quatrefoil.schema/Vec3Value) (-> JsObject) (:features :js-ffi)
        'create-polyhedron-element $ %{} 'CodeEntry
          :code $ quote $ defn create-polyhedron-element (params position rotation scale material)
            let
                vertices $ calcit.js/to-js-data
                  concat & $ prop-points-list params :vertices
                  {} $ :js-array true
                indices $ calcit.js/to-js-data
                  concat & $ prop-points-list params :indices
                  {} $ :js-array true
                radius $ quatrefoil.util.core/prop-number-or params :radius 1
                detail $ quatrefoil.util.core/prop-number-or params :detail 0
                geometry $ calcit.js/new THREE/PolyhedronGeometry vertices indices radius detail
                object3d $ calcit.js/new THREE/Mesh geometry $ create-material material
              enable-shadows! object3d
              set-position! object3d position
              set-rotation! object3d rotation
              set-scale! object3d scale
              , object3d
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (Option quatrefoil.schema/Vec3Value)
            Option $ List Number
            Option quatrefoil.schema/Vec3Value
            Map Tag quatrefoil.schema/MaterialValue
            -> JsObject
            :features :js-ffi
        'create-rect-area-light $ %{} 'CodeEntry
          :code $ quote $ defn create-rect-area-light (params position rotation)
            let
                color $ quatrefoil.util.core/prop-number-or params :color 0xffffff
                intensity $ quatrefoil.util.core/prop-number-or params :intensity 1
                width $ quatrefoil.util.core/prop-number-or params :width 10
                height $ quatrefoil.util.core/prop-number-or params :height 10
                coordinates $ quatrefoil.util.core/prop-numbers-or params :look-at $ [] 0 0 0
                object3d $ calcit.js/new THREE/RectAreaLight color intensity width height
                three-obj $ three-object object3d
              .lookAt three-obj
                .unwrap-or (nth coordinates 0) 0
                .unwrap-or (nth coordinates 1) 0
                .unwrap-or (nth coordinates 2) 0
              calcit.js/set!
                  js-cast object3d $ quote quatrefoil.dsl.object3d-dom/ShadowFlagsHost
                  , :castShadow
                , true
              set-position! object3d position
              set-rotation! object3d rotation
              .add three-obj $ calcit.js/new RectAreaLightHelper object3d
              , object3d
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (Option quatrefoil.schema/Vec3Value)
            Option $ List Number
            -> JsObject
            :features :js-ffi
        'create-shader-mesh $ %{} 'CodeEntry
          :code $ quote $ defn create-shader-mesh (attributes params position rotation scale material)
            let
                geometry $ let
                    g $ calcit.js/new THREE/BufferGeometry
                  set-geometry-attributes! g attributes
                  , g
                object3d $ calcit.js/new THREE/Mesh geometry $ create-material material
              enable-shadows! object3d
              set-position! object3d position
              set-rotation! object3d rotation
              set-scale! object3d scale
              , object3d
          :schema $ quote $ Fn
            List $ Map Tag quatrefoil.schema/AttributeValue
            Map Tag quatrefoil.schema/PropValue
            Option quatrefoil.schema/Vec3Value
            Option $ List Number
            Option quatrefoil.schema/Vec3Value
            Map Tag quatrefoil.schema/MaterialValue
            -> JsObject
            :features :js-ffi
        'create-shape $ %{} 'CodeEntry
          :code $ quote $ defn create-shape (element coord)
            let
                params $ :params element
                position $ :position element
                scale $ :scale element
                rotation $ :rotation element
                material $ :material element
                event $ :event element
              match (:name element) (:scene @*global-scene)
                :group $ create-group-element params position rotation scale
                :box $ create-box-element params position rotation scale material event coord
                :sphere $ create-sphere-element params position rotation scale material event coord
                :point-light $ create-point-light params position
                :spot-light $ create-spot-light params position
                :directional-light $ create-directional-light params position
                :ambient-light $ create-ambient-light params position
                :rect-area-light $ create-rect-area-light params position rotation
                :text $ create-text-element params position rotation scale material
                :line $ create-line-element params position rotation scale material
                :line-segments $ create-line-segments-element params position rotation scale material
                :mesh-line $ create-mesh-line-element params position rotation scale material
                :spline $ create-spline-element params position rotation scale material
                :torus $ create-torus-element params position rotation scale material
                :tube $ create-tube-element params position rotation scale material
                :shape $ create-shape-element params position rotation scale material
                :polyhedron $ create-polyhedron-element params position rotation scale material
                :plane-reflector $ create-plane-reflector params position rotation scale
                :parametric $ create-parametric-element params position rotation scale material
                :buffer-object $ create-buffer-object-element params position rotation scale material
                :shader-mesh $ create-shader-mesh (:attributes element) params position rotation scale material
                :some-object $ create-some-object params position rotation scale material
                _ $ do (js/console.warn "|Unknown element" element) (calcit.js/new THREE/Object3D)
          :schema $ quote $ Fn quatrefoil.schema/Shape (List Number) (-> JsObject) (:features :js-ffi :state)
        'create-shape-element $ %{} 'CodeEntry
          :code $ quote $ defn create-shape-element (params position rotation scale material)
            let
                shape-2d $ &let
                  s $ calcit.js/new THREE/Shape
                  &doseq
                    op $ quatrefoil.util.core/prop-list-or params :path $ []
                    match op
                      (quatrefoil.schema/ShapePathCommand cmd) (write-shape-path! s cmd)
                      _ &unit
                  , s
                geometry $ calcit.js/new THREE/ShapeGeometry shape-2d
                object3d $ calcit.js/new THREE/Mesh geometry $ create-material material
              enable-shadows! object3d
              set-position! object3d position
              set-rotation! object3d rotation
              set-scale! object3d scale
              , object3d
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (Option quatrefoil.schema/Vec3Value)
            Option $ List Number
            Option quatrefoil.schema/Vec3Value
            Map Tag quatrefoil.schema/MaterialValue
            -> JsObject
            :features :js-ffi
        'create-some-object $ %{} 'CodeEntry
          :code $ quote $ defn create-some-object (params position rotation scale material)
            let
                object3d $ calcit.js/new THREE/Object3D
                obj $ match (get params :key)
                  (:some v)
                    match v
                      (Tag asset-key) (get @*loaded-objects asset-key)
                      _ None
                  (:none) None
              set-position! object3d position
              set-rotation! object3d rotation
              set-scale! object3d scale
              enable-shadows! object3d
              if-let (loaded obj)
                .add (three-object object3d) loaded
                do
                  js/console.warn |object-not-loaded-for $ get params :key
                  , &unit
              , object3d
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (Option quatrefoil.schema/Vec3Value)
            Option $ List Number
            Option quatrefoil.schema/Vec3Value
            Map Tag quatrefoil.schema/MaterialValue
            -> JsObject
            :features :js-ffi :state
        'create-sphere-element $ %{} 'CodeEntry
          :code $ quote $ defn create-sphere-element (params position rotation scale material event coord)
            let
                geometry $ calcit.js/new THREE/SphereGeometry (quatrefoil.util.core/prop-number-or params :radius 8) (quatrefoil.util.core/prop-number-or params :width-segments 12) (quatrefoil.util.core/prop-number-or params :height-segments 12)
                object3d $ calcit.js/new THREE/Mesh geometry $ create-material material
                metadata-object $ js-cast object3d $ quote quatrefoil.dsl.object3d-dom/ObjectMetadataHost
              set-position! object3d position
              set-rotation! object3d rotation
              set-scale! object3d scale
              calcit.js/set! (metadata-object :coord) coord
              enable-shadows! object3d
              calcit.js/set! (metadata-object :event) event
              , object3d
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (Option quatrefoil.schema/Vec3Value)
            Option $ List Number
            Option quatrefoil.schema/Vec3Value
            Map Tag quatrefoil.schema/MaterialValue
            Map Tag quatrefoil.schema/EventHandler
            List Number
            -> JsObject
            :features :js-ffi
        'create-spline-element $ %{} 'CodeEntry
          :code $ quote $ defn create-spline-element (params position rotation scale material)
            let
                points0 $ prop-points-list params :points
                curve $ calcit.js/new THREE/CatmullRomCurve3 $ calcit.js/to-js-data
                  -> points0 $ map $ fn (p) (vector3-from-list p)
                  {} $ :js-array true
                points $ curve-get-points curve $ * 16 (count points0)
                geometry $ geometry-set-from-points (calcit.js/new THREE/BufferGeometry) points
                object3d $ calcit.js/new THREE/Line geometry $ create-material material
              enable-shadows! object3d
              set-position! object3d position
              set-rotation! object3d rotation
              set-scale! object3d scale
              , object3d
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (Option quatrefoil.schema/Vec3Value)
            Option $ List Number
            Option quatrefoil.schema/Vec3Value
            Map Tag quatrefoil.schema/MaterialValue
            -> JsObject
            :features :js-ffi
        'create-spot-light $ %{} 'CodeEntry
          :code $ quote $ defn create-spot-light (params position)
            let
                color $ quatrefoil.util.core/prop-number-or params :color 0xffffff
                intensity $ quatrefoil.util.core/prop-number-or params :intensity 1
                distance $ quatrefoil.util.core/prop-number-or params :distance 0
                angle $ quatrefoil.util.core/prop-number-or params :angle $ * 0.5 &PI
                penumbra $ quatrefoil.util.core/prop-number-or params :penumbra 0.5
                decay $ quatrefoil.util.core/prop-number-or params :decay 1.5
                object3d $ calcit.js/new THREE/SpotLight color intensity distance angle penumbra decay
              configure-light-shadow! object3d -0.0005
              set-position! object3d position
              js/console.log |Light: object3d
              , object3d
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (Option quatrefoil.schema/Vec3Value) (-> JsObject) (:features :js-ffi)
        'create-text-element $ %{} 'CodeEntry
          :code $ quote $ defn create-text-element (params position rotation scale material)
            let
                text-opts $ calcit.js/to-js-data params
                _ $ calcit.js/set!
                    js-cast text-opts $ quote quatrefoil.dsl.object3d-dom/TextOptionsHost
                    , :font
                  , font-resource
                geometry $ calcit.js/new TextGeometry (quatrefoil.util.core/prop-string-or params :text |Quatrefoil) text-opts
                object3d $ calcit.js/new THREE/Mesh geometry $ create-material material
              set-position! object3d position
              set-rotation! object3d rotation
              set-scale! object3d scale
              enable-shadows! object3d
              , object3d
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (Option quatrefoil.schema/Vec3Value)
            Option $ List Number
            Option quatrefoil.schema/Vec3Value
            Map Tag quatrefoil.schema/MaterialValue
            -> JsObject
            :features :js-ffi
        'create-torus-element $ %{} 'CodeEntry
          :code $ quote $ defn create-torus-element (params position rotation scale material)
            let
                geometry $ -> $ calcit.js/new THREE/TorusGeometry (quatrefoil.util.core/prop-number-or params :r1 1) (quatrefoil.util.core/prop-number-or params :r2 0.4) (quatrefoil.util.core/prop-number-or params :s1 12) (quatrefoil.util.core/prop-number-or params :s2 48)
                  quatrefoil.util.core/prop-number-or params :arc $ * 2 &PI
                object3d $ calcit.js/new THREE/Mesh geometry $ create-material material
              enable-shadows! object3d
              set-position! object3d position
              set-scale! object3d scale
              , object3d
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (Option quatrefoil.schema/Vec3Value)
            Option $ List Number
            Option quatrefoil.schema/Vec3Value
            Map Tag quatrefoil.schema/MaterialValue
            -> JsObject
            :features :js-ffi
        'create-tube-element $ %{} 'CodeEntry
          :code $ quote $ defn create-tube-element (params position rotation scale material)
            let
                default-fn $ fn (t factor)
                  fn-type $ Fn Number quatrefoil.schema/PropValue $ -> (List Number)
                  [] t 0 0
                points-fn $ match (get params :points-fn)
                  (:some v)
                    match v
                      (quatrefoil.schema/CurveFn cf)
                        match cf
                          (:tube f) f
                          _ default-fn
                      _ default-fn
                  (:none) default-fn
                factor $ match (get params :factor)
                  (:some v) v
                  (:none) 1
                curve-builder $ js-cast make_tube_curve $ Fn
                  Fn Number Number (-> JsObject) (:features :js-ffi)
                  , Number (-> JsObject)
                wrapped-fn $ fn (t _unused)
                  fn-type $ Fn Number Number (-> JsObject) (:features :js-ffi)
                  let[] (x y z) (points-fn t factor)
                    js-object $ |get $ fn (idx)
                      fn-type $ Fn Number $ -> Number
                      match idx (0 x) (1 y) (_ z)
                tubular $ quatrefoil.util.core/prop-number-or params :tubular-segments $ quatrefoil.util.core/prop-number-or params :tubular 40
                radial $ quatrefoil.util.core/prop-number-or params :radial-segments $ quatrefoil.util.core/prop-number-or params :radial 8
                geometry $ calcit.js/new THREE/TubeGeometry (curve-builder wrapped-fn 1) tubular (quatrefoil.util.core/prop-number-or params :radius 2) radial $ quatrefoil.util.core/prop-bool-or params :closed? false
                object3d $ calcit.js/new THREE/Mesh geometry $ create-material material
              enable-shadows! object3d
              set-position! object3d position
              set-rotation! object3d rotation
              set-scale! object3d scale
              , object3d
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (Option quatrefoil.schema/Vec3Value)
            Option $ List Number
            Option quatrefoil.schema/Vec3Value
            Map Tag quatrefoil.schema/MaterialValue
            -> JsObject
            :features :js-ffi
        'curve-get-points $ %{} 'CodeEntry
          :code $ quote $ defn curve-get-points (curve n)
            contract/expect-object |Curve.getPoints $ .getPoints (js-cast curve 'quatrefoil.dsl.object3d-dom/CurveHost) n
          :schema $ quote $ Fn JsObject Number (-> JsObject) (:features :js-ffi)
        'enable-shadows! $ %{} 'CodeEntry
          :code $ quote $ defn enable-shadows! (object3d)
            let
                shadow-obj $ js-cast object3d 'quatrefoil.dsl.object3d-dom/ShadowFlagsHost
              calcit.js/set! (shadow-obj :castShadow) true
              calcit.js/set! (shadow-obj :receiveShadow) true
              , &unit
          :schema $ quote $ Fn JsObject (-> Unit) (:features :js-ffi)
        'ffi-object $ %{} 'CodeEntry
          :code $ quote $ defn ffi-object (x) x
          :schema $ quote $ Fn JsObject (-> JsObject) (:features :js-ffi)
        'font-resource $ %{} 'CodeEntry
          :code $ quote $ def font-resource (load-font-resource)
          :schema $ quote JsObject
        'geometry-compute-normals! $ %{} 'CodeEntry
          :code $ quote $ defn geometry-compute-normals! (g)
            .computeVertexNormals $ js-cast g 'GeometryNormalComputer
            , &unit
          :schema $ quote $ Fn JsObject (-> Unit) (:features :js-ffi)
        'geometry-set-attribute! $ %{} 'CodeEntry
          :code $ quote $ defn geometry-set-attribute! (g name attr)
            .setAttribute (js-cast g 'GeometryAttributeWriter) name attr
            , &unit
          :schema $ quote $ Fn JsObject String JsObject (-> Unit) (:features :js-ffi)
        'geometry-set-from-points $ %{} 'CodeEntry
          :code $ quote $ defn geometry-set-from-points (g points)
            contract/expect-object |BufferGeometry.setFromPoints $ .setFromPoints (js-cast g 'quatrefoil.dsl.object3d-dom/PointsGeometryHost) points
          :schema $ quote $ Fn JsObject JsObject (-> JsObject) (:features :js-ffi)
        'geometry-set-index! $ %{} 'CodeEntry
          :code $ quote $ defn geometry-set-index! (g indices)
            .setIndex (js-cast g 'GeometryIndexWriter) indices
            , &unit
          :schema $ quote $ Fn JsObject ArrayLengthHost (-> Unit) (:features :js-ffi)
        'hit-coordinate $ %{} 'CodeEntry
          :doc "|Normalize optional application coordinate metadata on a Three.js intersection into Option<List<Number>>; absence is not a malformed required host field."
          :code $ quote $ defn hit-coordinate (target)
            let
                hit $ js-cast target 'quatrefoil.dsl.object3d-dom/IntersectionHost
              match
                try-js-cast (hit :object) 'quatrefoil.dsl.object3d-dom/ObjectMetadataHost
                (:some metadata)
                  let
                      coord $ metadata :coord
                    if (js-present? coord)
                      Some $ quatrefoil.util.core/require-decoded $ try-decode-map-as coord (List Number)
                      , None
                (:none) None
          :schema $ quote $ Fn JsObject
            -> $ Option $ List Number
            :features :js-ffi
        'interactive-hit? $ %{} 'CodeEntry
          :doc "|Read optional application event metadata on arbitrary Three.js objects; ordinary meshes and imported GLTF nodes may lack this property. Keep raw optional lookup semantics at this single adapter."
          :code $ quote $ defn interactive-hit? (target pos hits)
            let
                hit $ js-cast target 'quatrefoil.dsl.object3d-dom/IntersectionHost
              match
                try-js-cast (hit :object) 'quatrefoil.dsl.object3d-dom/ObjectMetadataHost
                (:some metadata)
                  js-present? $ metadata :event
                (:none) false
          :schema $ quote $ Fn JsObject Number JsArrayHost (-> Bool) (:features :js-ffi)
        'js-number $ %{} 'CodeEntry
          :code $ quote $ defn js-number (value)
            quatrefoil.util.core/require-decoded $ try-decode-map-as value 'Number
          :schema $ quote $ Fn Input (-> Number) (:generics Input) (:features :js-ffi)
        'load-file $ %{} 'CodeEntry
          :code $ quote $ defmacro load-file (filename)
            let
                path $ str filename
              quasiquote $ include-text ~path
          :schema $ quote $ Macro (Expr String)
            -> $ Expr String
        'load-font-resource $ %{} 'CodeEntry
          :code $ quote $ defn load-font-resource ()
            calcit.js/new Font $ js/JSON.parse $ load-file |assets/hind.json
          :schema $ quote $ Fn (-> JsObject) (:features :js-ffi)
        'mesh-line-set-points! $ %{} 'CodeEntry
          :code $ quote $ defn mesh-line-set-points! (g points)
            .setPoints (js-cast g MeshLineGeometryHost) points
            , &unit
          :schema $ quote $ Fn JsObject JsObject (-> Unit) (:features :js-ffi)
        'on-canvas-click $ %{} 'CodeEntry
          :code $ quote $ defn on-canvas-click (event)
            let
                event-host $ js-ffi.browser/mouse-event-host event
                win $ quatrefoil.util.core/window-metrics
                mouse $ calcit.js/new THREE/Vector2
                  dec $ * 2 $ / (event-host :client-x) (win :innerWidth)
                  - 1 $ * 2 $ / (event-host :client-y) (win :innerHeight)
                raycaster $ js-cast (calcit.js/new THREE/Raycaster) (quote quatrefoil.dsl.object3d-dom/RaycasterHost)
                camera @*global-camera
              if (js-present? camera)
                do (.setFromCamera raycaster mouse camera)
                  let
                      intersects $ .filter
                        .intersectObjects raycaster $ let
                            children $ calcit.js/js-array
                            collect! $ fn (x)
                              fn-type $ Fn JsObject (-> Unit) (:features :io :js-ffi :state)
                              push-array! children x
                              , &unit
                          collect-children @*global-scene collect!
                          , children
                        , interactive-hit?
                      target $ .at intersects 0
                    if (js-present? target) (call-event-on-target! target event)
                      do (reset! *focused-coord None) (println "|lose focus")
                , &unit
              , &unit
          :schema $ quote $ Fn js-ffi.browser/EventHost (-> Unit) (:features :io :js-ffi :state)
        'on-control-event $ %{} 'CodeEntry
          :code $ quote $ defn on-control-event (move delta elapsed)
            match @*focused-coord
              (:some coord)
                let
                    element-tree @*global-tree
                    target-el $ find-element element-tree coord
                  if (js-present? target-el)
                    match
                      get (:event target-el) :control
                      (:some handler)
                        let
                            d! @*proxied-dispatch
                          if (js-present? d!)
                            match handler
                              (:control f) (f move delta elapsed d!)
                              _ &unit
                            , &unit
                      (:none) &unit
                    , &unit
              (:none) (println "|no focused coord to control")
            , &unit
          :schema $ quote $ Fn (List Number) (List Number) Number (-> Unit) (:features :io :js-ffi :state)
        'on-gamepad-event $ %{} 'CodeEntry
          :code $ quote $ defn on-gamepad-event (info elapsed)
            match @*focused-coord
              (:some coord)
                let
                    element-tree @*global-tree
                    target-el $ find-element element-tree coord
                  if (js-present? target-el)
                    match
                      get (:event target-el) :gamepad
                      (:some handler)
                        let
                            d! @*proxied-dispatch
                          if (js-present? d!)
                            match handler
                              (:gamepad f) (f info elapsed d!)
                              _ &unit
                            , &unit
                      (:none) &unit
                    , &unit
              (:none) (println "|no focused coord to control")
            , &unit
          :schema $ quote $ Fn quatrefoil.schema/GamepadEventInfo Number (-> Unit) (:features :io :js-ffi :state)
        'prop-points-list $ %{} 'CodeEntry
          :code $ quote $ defn prop-points-list (params key)
            match (get params key)
              (:some v)
                match v
                  (List xs)
                    map xs $ fn (item)
                      match item
                        (List nums)
                          map nums $ fn (n)
                            match n
                              (Number x) x
                              _ 0
                        _ $ [] 0 0 0
                  _ $ []
              (:none) ([])
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) Tag
            -> $ List $ List Number
        'prop-segments-list $ %{} 'CodeEntry
          :code $ quote $ defn prop-segments-list (params key)
            match (get params key)
              (:some v)
                match v
                  (List xs)
                    map xs $ fn (seg)
                      match seg
                        (List pts)
                          map pts $ fn (pt)
                            match pt
                              (List nums)
                                map nums $ fn (n)
                                  match n
                                    (Number x) x
                                    _ 0
                              _ $ [] 0 0 0
                        _ $ []
                  _ $ []
              (:none) ([])
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) Tag
            -> $ List $ List (List Number)
        'push-array! $ %{} 'CodeEntry
          :code $ quote $ defn push-array! (xs x)
            quatrefoil.util.core/require-decoded $ try-decode-map-as
              .push (js-cast xs 'quatrefoil.dsl.object3d-dom/JsArrayHost) x
              , 'Number
          :schema $ quote $ Fn JsObject JsObject (-> Number) (:features :js-ffi)
        'read-vec3 $ %{} 'CodeEntry
          :doc "|Decode a position/scale prop, require exactly three components, and return a fixed-length Number Tuple."
          :code $ quote $ defn read-vec3 (raw)
            match
              quatrefoil.util.core/require-decoded $ try-decode-map-as raw quatrefoil.schema/Vec3Value
              (V3 v)
                match v $
                  :v3 x y z
                  [] x y z
              (List xs)
                if
                  = 3 $ count xs
                  let[] (x y z) xs $ [] x y z
                  raise "|[Quatrefoil] expected exactly three Vec3 components"
          :schema $ quote $ Fn Input
            -> $ Tuple Number Number Number
            :generics Input
          :tests $ []
            %{} 'TestEntry (:name |accepts-v3-and-three-number-list)
              :code $ quote $ do
                assert= ([] 1 2 3)
                  read-vec3 $ [] 1 2 3
                assert= ([] 4 5 6)
                  read-vec3 $ quaternion.vector/v3 4 5 6
            %{} 'TestEntry
              :expect-trap "|[Quatrefoil] expected exactly three Vec3 components"
              :name |rejects-non-triple-lists
              :code $ quote $ read-vec3 ([])
            %{} 'TestEntry
              :expect-trap "|[Quatrefoil] expected exactly three Vec3 components"
              :name |rejects-two-element-list
              :code $ quote $ read-vec3 ([] 1 2)
            %{} 'TestEntry
              :expect-trap "|[Quatrefoil] expected exactly three Vec3 components"
              :name |rejects-four-element-list
              :code $ quote $ read-vec3 ([] 1 2 3 4)
        'set-geometry-attributes! $ %{} 'CodeEntry
          :code $ quote $ defn set-geometry-attributes! (g attributes)
            &doseq (info attributes)
              let
                  name $ match (get info :id)
                    (:some id)
                      match id
                        (String s) s
                        (Tag t) (.to-string t)
                        (Symbol s) (.to-string s)
                        (Number n) (.to-string n)
                        (Bool b) (.to-string b)
                        _ $ raise |geometry-attribute-id-must-be-a-scalar
                    (:none) |
                  buffer $ match (get info :buffer)
                    (:some b)
                      match b
                        (List xs) xs
                        _ $ raise |geometry-attribute-buffer-must-be-list
                    (:none) (raise |missing-geometry-attribute-buffer)
                  size $ match (get info :size)
                    (:some s)
                      match s
                        (Number n) n
                        _ $ raise |geometry-attribute-size-must-be-number
                    (:none) (raise |missing-geometry-attribute-size)
                  type $ match (get info :type)
                    (:some t)
                      match t
                        (Tag tag) tag
                        _ :unknown
                    (:none) :unknown
                  attr $ match type
                    :f32 $ calcit.js/new THREE/Float32BufferAttribute
                      calcit.js/to-js-data buffer $ {} $ :js-array true
                      , size
                    :u8 $ calcit.js/new THREE/Float32BufferAttribute
                      calcit.js/to-js-data buffer $ {} $ :js-array true
                      , size
                    _ $ do (js/console.warn "|use f32 as default attribute type")
                      calcit.js/new THREE/Float32BufferAttribute
                        calcit.js/to-js-data buffer $ {} $ :js-array true
                        , size
                geometry-set-attribute! g name attr
          :schema $ quote $ Fn JsObject
            List $ Map Tag quatrefoil.schema/AttributeValue
            -> Unit
            :features :js-ffi
        'set-perspective-camera! $ %{} 'CodeEntry
          :code $ quote $ defn set-perspective-camera! (params)
            let
                fov $ quatrefoil.util.core/prop-number-or params :fov 50
                aspect $ quatrefoil.util.core/prop-number-or params :aspect 1
                near $ quatrefoil.util.core/prop-number-or params :near 0.1
                far $ quatrefoil.util.core/prop-number-or params :far 2000
                object3d $ calcit.js/new THREE/PerspectiveCamera fov aspect near far
              match (get params :position)
                (:none) &unit
                (:some raw-position)
                  match raw-position
                    (quaternion.vector/V3 v) (set-position-value! object3d v)
                    (List xs)
                      set-position-value! object3d $ map xs $ fn (x)
                        match x
                          (Number n) n
                          _ 0
                    _ &unit
              reset! *global-camera object3d
              , &unit
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) (-> Unit) (:features :js-ffi :state)
        'set-position! $ %{} 'CodeEntry
          :doc "|Apply an optional position to a three.js object; none leaves the object's own default."
          :code $ quote $ defn set-position! (object position-option)
            match position-option
              (:some value) (set-position-value! object value)
              (:none) &unit
          :schema $ quote $ Fn JsObject (Option quatrefoil.schema/Vec3Value) (-> Unit) (:features :js-ffi)
        'set-position-value! $ %{} 'CodeEntry
          :doc "|Set a three.js position from a `:position` prop, a V3 or a list of three numbers."
          :code $ quote $ defn set-position-value! (object position)
            let[] (x y z) (read-vec3 position)
              .set
                  js-cast object 'quatrefoil.dsl.object3d-dom/TransformHost
                  , :position
                , x y z
            , &unit
          :schema $ quote $ Fn JsObject quatrefoil.schema/Vec3Value (-> Unit) (:features :js-ffi)
        'set-rotation! $ %{} 'CodeEntry
          :doc "|Apply an optional rotation to a three.js object; none leaves the object's own default."
          :code $ quote $ defn set-rotation! (object rotation-option)
            match rotation-option
              (:some value) (set-rotation-value! object value)
              (:none) &unit
          :schema $ quote $ Fn JsObject
            Option $ List Number
            -> Unit
            :features :js-ffi
        'set-rotation-value! $ %{} 'CodeEntry
          :code $ quote $ defn set-rotation-value! (object3d rotation)
            if (js-present? rotation)
              let[] (x y z)
                quatrefoil.util.core/require-decoded $ try-decode-map-as rotation $ List Number
                .set
                    js-cast object3d 'quatrefoil.dsl.object3d-dom/TransformHost
                    , :rotation
                  , x y z
            , &unit
          :schema $ quote $ Fn JsObject
            JsNullish $ List Number
            -> Unit
            :features :js-ffi
        'set-scale! $ %{} 'CodeEntry
          :doc "|Apply an optional scale to a three.js object; none leaves the object's own default."
          :code $ quote $ defn set-scale! (object scale-option)
            match scale-option
              (:some value) (set-scale-value! object value)
              (:none) &unit
          :schema $ quote $ Fn JsObject (Option quatrefoil.schema/Vec3Value) (-> Unit) (:features :js-ffi)
        'set-scale-value! $ %{} 'CodeEntry
          :doc "|Set a three.js scale from a `:scale` prop, a V3 or a list of three numbers; zero factors are nudged by `scale-zero`."
          :code $ quote $ defn set-scale-value! (object scale)
            let[] (x y z) (read-vec3 scale)
              .set
                  js-cast object 'quatrefoil.dsl.object3d-dom/TransformHost
                  , :scale
                scale-zero x
                scale-zero y
                scale-zero z
            , &unit
          :schema $ quote $ Fn JsObject quatrefoil.schema/Vec3Value (-> Unit) (:features :js-ffi)
        'three-object $ %{} 'CodeEntry
          :code $ quote $ defn three-object (value) (js-cast value 'quatrefoil.dsl.object3d-dom/ThreeObjectHost)
          :schema $ quote $ Fn T (-> ThreeObjectHost) (:generics T) (:features :js-ffi)
        'vector3-from-list $ %{} 'CodeEntry
          :code $ quote $ defn vector3-from-list (coordinates)
            calcit.js/new THREE/Vector3
              .unwrap-or (nth coordinates 0) 0
              .unwrap-or (nth coordinates 1) 0
              .unwrap-or (nth coordinates 2) 0
          :schema $ quote $ Fn (List Number) (-> JsObject) (:features :js-ffi)
        'write-shape-path! $ %{} 'CodeEntry
          :code $ quote $ defn write-shape-path! (s op)
            let
                shape-host $ js-cast s $ quote quatrefoil.dsl.object3d-dom/Shape2DHost
              match op
                (:move-to x y) (.moveTo shape-host x y)
                (:line-to x y) (.lineTo shape-host x y)
                (:quadratic-curve-to x0 y0 x1 y1) (.quadraticCurveTo shape-host x0 y0 x1 y1)
                (:bezier-curve-to x0 y0 x1 y1 x2 y2) (.bezierCurveTo shape-host x0 y0 x1 y1 x2 y2)
            , &unit
          :schema $ quote $ Fn JsObject quatrefoil.schema/ShapePathCommand (-> Unit) (:features :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.dsl.object3d-dom $ :require
          quatrefoil.util.core :refer $ purify-tree collect-children find-element scale-zero
          quatrefoil.globals :refer $ *loaded-objects
          |three :as THREE
          |three/examples/jsm/geometries/TextGeometry :refer $ TextGeometry
          quatrefoil.globals :refer $ *global-renderer *global-camera *global-scene *global-tree *proxied-dispatch
          |three/examples/jsm/helpers/RectAreaLightHelper :refer $ RectAreaLightHelper
          |three/examples/jsm/objects/Reflector :refer $ Reflector
          |three/examples/jsm/loaders/FontLoader :refer $ Font
          |three/examples/jsm/geometries/ParametricGeometry :refer $ ParametricGeometry
          |meshline :refer $ MeshLineGeometry MeshLineMaterial raycast
          js-ffi.contract :as contract
          |@quatrefoil/utils :refer $ make_tube_curve
    'quatrefoil.dsl.patch $ %{} 'FileEntry
      :defs $ {}
        'ColorHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ColorHost
            .set $ Fn quatrefoil.dsl.patch/ColorHost JsObject $ -> quatrefoil.dsl.patch/ColorHost
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'ColoredMaterialHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ColoredMaterialHost (:color 'quatrefoil.dsl.patch/ColorHost)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'MaterialHost $ %{} 'CodeEntry
          :code $ quote $ deftrait MaterialHost (:opacity 'Number) (:transparent 'Bool) (:needsUpdate 'Bool)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :needsUpdate :opacity :transparent
          :schema $ quote Trait
        'MeshGeometryHost $ %{} 'CodeEntry
          :code $ quote $ deftrait MeshGeometryHost (:geometry 'JsObject)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'MeshLineMaterialHost $ %{} 'CodeEntry
          :code $ quote $ deftrait MeshLineMaterialHost (:lineWidth 'Number)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :lineWidth
          :schema $ quote Trait
        'MeshMaterialHost $ %{} 'CodeEntry
          :code $ quote $ deftrait MeshMaterialHost (:material 'quatrefoil.dsl.patch/MaterialHost)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :material
          :schema $ quote Trait
        'ShaderMaterialHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ShaderMaterialHost (:uniforms 'JsObject) (:fragmentShader 'String) (:vertexShader 'String)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :fragmentShader :uniforms :vertexShader
          :schema $ quote Trait
        'WireframeMaterialHost $ %{} 'CodeEntry
          :code $ quote $ deftrait WireframeMaterialHost (:wireframe 'Bool)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :writable $ #{} :wireframe
          :schema $ quote Trait
        'add-children $ %{} 'CodeEntry
          :code $ quote $ defn add-children (target coord op-data)
            &doseq (entry op-data)
              let[] (key tree) entry $ .add-by! (js-cast target quatrefoil.dsl.object3d-dom/TreeChildrenHost) key $ quatrefoil.dsl.object3d-dom/three-object
                build-tree (conj coord key) tree
          :schema $ quote $ Fn JsObject (List Number)
            Set $ Tuple Number $ JsNullish quatrefoil.schema/Shape
            -> Unit
            :features :js-ffi :state
        'add-element $ %{} 'CodeEntry
          :code $ quote $ defn add-element (target coord op-data)
            match (last coord)
              (:none) (js/console.warn "|Cannot remove by empty coord!")
              (:some idx)
                let
                    parent $ reach-object3d @*global-scene $ butlast coord
                  .add-by! (js-cast parent quatrefoil.dsl.object3d-dom/TreeChildrenHost) idx $ quatrefoil.dsl.object3d-dom/three-object $ build-tree coord op-data
            , &unit
          :schema $ quote $ Fn JsObject (List Number) quatrefoil.schema/RenderTree (-> Unit) (:features :js-ffi :state)
        'apply-changes $ %{} 'CodeEntry
          :code $ quote $ defn apply-changes (changes)
            ; js/console.log |changes (count changes) changes
            &doseq (patch changes)
              let
                  coord $ :coord patch
                  target $ reach-object3d @*global-scene coord
                match (:change patch)
                  (:add-material op-data) (update-material target coord op-data)
                  (:update-material op-data) (update-material target coord op-data)
                  (:remove-material op-data) (remove-material target coord op-data)
                  (:replace-material op-data) (replace-material target coord op-data)
                  (:remove-children op-data) (remove-children target coord op-data)
                  (:add-children op-data) (add-children target coord op-data)
                  (:add-element op-data) (add-element target coord op-data)
                  (:remove-element) (remove-element target coord)
                  (:replace-element op-data) (replace-element target coord op-data)
                  (:change-position op-data) (set-position-value! target op-data)
                  (:change-rotation op-data) (set-rotation-value! target op-data)
                  (:change-scale op-data) (set-scale-value! target op-data)
                  (:change-attributes op-data)
                    set-geometry-attributes!
                        js-cast target 'quatrefoil.dsl.patch/MeshGeometryHost
                        , :geometry
                      , op-data
                  (:add-events _names) (js/console.warn "|Unknown op:" :add-events)
                  (:remove-events _names) (js/console.warn "|Unknown op:" :remove-events)
          :schema $ quote $ Fn (List quatrefoil.schema/ScenePatch) (-> Unit) (:features :io :js-ffi :state)
        'ffi-object $ %{} 'CodeEntry
          :code $ quote $ defn ffi-object (x) x
          :schema $ quote $ Fn JsObject (-> JsObject) (:features :js-ffi)
        'remove-children $ %{} 'CodeEntry
          :code $ quote $ defn remove-children (target coord op-data)
            &doseq (child-key op-data)
              .remove-by! (js-cast target quatrefoil.dsl.object3d-dom/TreeChildrenHost) child-key
          :schema $ quote $ Fn JsObject (List Number) (Set Number) (-> Unit) (:features :js-ffi)
        'remove-element $ %{} 'CodeEntry
          :code $ quote $ defn remove-element (target coord)
            match (last coord)
              (:none) (js/console.warn "|Cannot remove by empty coord!")
              (:some idx)
                let
                    parent $ reach-object3d @*global-scene $ butlast coord
                  .remove-by! (js-cast parent quatrefoil.dsl.object3d-dom/TreeChildrenHost) idx
            , &unit
          :schema $ quote $ Fn JsObject (List Number) (-> Unit) (:features :js-ffi :state)
        'remove-material $ %{} 'CodeEntry
          :code $ quote $ defn remove-material (target coord op-data)
            let
                material $
                  js-cast target 'quatrefoil.dsl.patch/MeshMaterialHost
                  , :material
              &doseq (entry op-data)
                match entry
                  :opacity $ calcit.js/set! (material :opacity) 0.9
                  :transparent $ calcit.js/set! (material :transparent) true
                  _ $ println "|Unknown material prop:" op-data
          :schema $ quote $ Fn JsObject (List Number) (Set Tag) (-> Unit) (:features :io :js-ffi)
        'replace-element $ %{} 'CodeEntry
          :code $ quote $ defn replace-element (target coord op-data)
            match (last coord)
              (:none) (js/console.warn "|Cannot replace with empty coord!")
              (:some idx)
                let
                    parent $ reach-object3d @*global-scene $ butlast coord
                  .replace-by! (js-cast parent quatrefoil.dsl.object3d-dom/TreeChildrenHost) idx $ quatrefoil.dsl.object3d-dom/three-object $ build-tree coord op-data
            , &unit
          :schema $ quote $ Fn JsObject (List Number) (JsNullish quatrefoil.schema/Shape) (-> Unit) (:features :js-ffi :state)
        'replace-material $ %{} 'CodeEntry
          :code $ quote $ defn replace-material (target coord op-data)
            calcit.js/set!
                js-cast target 'quatrefoil.dsl.patch/MeshMaterialHost
                , :material
              js-cast (create-material op-data) 'quatrefoil.dsl.patch/MaterialHost
            , &unit
          :schema $ quote $ Fn JsObject (List Number) (Map Tag quatrefoil.schema/MaterialValue) (-> Unit) (:features :js-ffi)
        'update-material $ %{} 'CodeEntry
          :code $ quote $ defn update-material (target coord op-data)
            let
                material $
                  js-cast target 'quatrefoil.dsl.patch/MeshMaterialHost
                  , :material
              &doseq
                entry $ &map:to-list op-data
                let[] (param new-value) entry $ match param
                  :color $ .set
                      js-cast material 'quatrefoil.dsl.patch/ColoredMaterialHost
                      , :color
                    calcit.js/new THREE/Color new-value
                  :opacity $ match new-value
                    (Number n)
                      calcit.js/set! (material :opacity) n
                    _ &unit
                  :transparent $ match new-value
                    (Bool b)
                      calcit.js/set! (material :transparent) b
                    _ &unit
                  :lineWidth $ match new-value
                    (Number n)
                      calcit.js/set!
                          js-cast material 'quatrefoil.dsl.patch/MeshLineMaterialHost
                          , :lineWidth
                        , n
                    _ &unit
                  :uniforms $ match new-value
                    (Map m)
                      calcit.js/set!
                          js-cast material 'quatrefoil.dsl.patch/ShaderMaterialHost
                          , :uniforms
                        calcit.js/to-js-data m
                    _ &unit
                  :fragmentShader $ match new-value
                    (String s)
                      calcit.js/set!
                          js-cast material 'quatrefoil.dsl.patch/ShaderMaterialHost
                          , :fragmentShader
                        , s
                    _ &unit
                  :vertexShader $ match new-value
                    (String s)
                      calcit.js/set!
                          js-cast material 'quatrefoil.dsl.patch/ShaderMaterialHost
                          , :vertexShader
                        , s
                    _ &unit
                  :wireframe $ match new-value
                    (Bool b)
                      calcit.js/set!
                          js-cast material 'quatrefoil.dsl.patch/WireframeMaterialHost
                          , :wireframe
                        , b
                    _ &unit
                  _ $ js/console.log "|Unknown param:" param
              calcit.js/set! (material :needsUpdate) true
              , &unit
          :schema $ quote $ Fn JsObject (List Number) (Map Tag quatrefoil.schema/MaterialValue) (-> Unit) (:features :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.dsl.patch $ :require
          quatrefoil.dsl.object3d-dom :refer $ build-tree set-position-value! set-rotation-value! set-scale-value! create-material
          quatrefoil.util.core :refer $ reach-object3d scale-zero
          quatrefoil.dsl.object3d-dom :refer $ set-geometry-attributes!
          quatrefoil.globals :refer $ *global-scene
          |three :as THREE
    'quatrefoil.globals $ %{} 'FileEntry
      :defs $ {}
        '*global-camera $ %{} 'CodeEntry
          :code $ quote $ defref *global-camera (empty-nullish)
          :schema $ quote $ Ref (JsNullish JsObject)
        '*global-composer $ %{} 'CodeEntry
          :code $ quote $ defref *global-composer (empty-nullish)
          :schema $ quote $ Ref (JsNullish JsObject)
        '*global-renderer $ %{} 'CodeEntry
          :code $ quote $ defref *global-renderer (empty-nullish)
          :schema $ quote $ Ref (JsNullish JsObject)
        '*global-scene $ %{} 'CodeEntry
          :code $ quote $ defref *global-scene (make-global-scene)
          :schema $ quote $ Ref JsObject
        '*global-time $ %{} 'CodeEntry
          :code $ quote $ defref *global-time 0
          :schema $ quote $ Ref Number
        '*global-tree $ %{} 'CodeEntry
          :code $ quote $ defref *global-tree (empty-nullish)
          :schema $ quote $ Ref (JsNullish quatrefoil.schema/RenderTree)
        '*loaded-objects $ %{} 'CodeEntry
          :code $ quote $ defref *loaded-objects ({})
          :schema $ quote $ Ref (Map Tag JsObject)
        '*proxied-dispatch $ %{} 'CodeEntry
          :code $ quote $ defref *proxied-dispatch (empty-nullish)
          :schema $ quote $ Ref (JsNullish quatrefoil.schema/DispatchFn)
        '*viewer-angle $ %{} 'CodeEntry
          :code $ quote $ defref *viewer-angle (&/ &PI 2)
          :schema $ quote $ Ref Number
        '*viewer-y-shift $ %{} 'CodeEntry
          :code $ quote $ defref *viewer-y-shift 0
          :schema $ quote $ Ref Number
        'empty-nullish $ %{} 'CodeEntry
          :code $ quote $ defn empty-nullish () nil
          :schema $ quote $ Fn
            -> $ JsNullish T
            :generics T
            :features :js-ffi
        'make-global-scene $ %{} 'CodeEntry
          :code $ quote $ defn make-global-scene () (calcit.js/new THREE/Scene)
          :schema $ quote $ Fn (-> JsObject) (:features :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.globals $ :require (|three :as THREE)
    'quatrefoil.hooks $ %{} 'FileEntry
      :defs $ {}
        'SceneStateSlot $ %{} 'CodeEntry
          :doc "|Typed cursor-backed local state slot for Quatrefoil 3D components."
          :code $ quote $ defstruct SceneStateSlot (:generics S) (:impls SceneStateSlotOps) (:value S) (:default S)
            :cursor $ List Tag
            :encode $ Fn S $ -> (JsNullish quatrefoil.schema/StateValue)
          :schema $ quote StructDef
        'SceneStateSlotImpl $ %{} 'CodeEntry
          :code $ quote $ defimpl SceneStateSlot SceneStateSlotOps
            :types $ Value S
            .get $ fn (self)
              fn-type $ Fn (SceneStateSlot S) (-> S) (:generics S)
              :value self
            .cursor $ fn (self)
              fn-type $ Fn (SceneStateSlot S)
                -> $ List Tag
                :generics S
              :cursor self
            .set! $ fn (self d! next-value)
              fn-type $ Fn (SceneStateSlot S) DispatchFn S (-> Unit) (:generics S) (:features :io :js-ffi :state)
              let
                  encode $ :encode self
                d! (:cursor self) (encode next-value)
            .update! $ fn (self d! f)
              fn-type $ Fn (SceneStateSlot S) DispatchFn
                Fn S $ -> S
                -> Unit
                :generics S
                :features :io :js-ffi :state
              let
                  encode $ :encode self
                  next-value $ f $ :value self
                d! (:cursor self) (encode next-value)
            .reset! $ fn (self d!)
              fn-type $ Fn (SceneStateSlot S) DispatchFn (-> Unit) (:generics S) (:features :io :js-ffi :state)
              let
                  encode $ :encode self
                d! (:cursor self)
                  encode $ :default self
          :schema $ quote Impl
        'SceneStateSlotOps $ %{} 'CodeEntry
          :doc "|Operations on a typed local scene state slot backed by Quatrefoil's StateMap cursor."
          :code $ quote $ deftrait SceneStateSlotOps (:types Value)
            .get $ Fn Self $ -> Self::Value
            .cursor $ Fn Self $ -> (List Tag)
            .set! $ Fn Self quatrefoil.schema/DispatchFn Self::Value (-> Unit) (:features :io :js-ffi :state)
            .update! $ Fn Self quatrefoil.schema/DispatchFn
              Fn Self::Value $ -> Self::Value
              -> Unit
              :features :io :js-ffi :state
            .reset! $ Fn Self quatrefoil.schema/DispatchFn (-> Unit) (:features :io :js-ffi :state)
          :schema $ quote Trait
        'ViewPlugin $ %{} 'CodeEntry
          :doc "|Simple QuatrefoilPlugin adapter wrapping a concrete RenderTree."
          :code $ quote $ defstruct ViewPlugin (:impls quatrefoil.schema/QuatrefoilPlugin) (:tree quatrefoil.schema/RenderTree)
          :schema $ quote StructDef
        'ViewPluginImpl $ %{} 'CodeEntry
          :code $ quote $ defimpl ViewPlugin quatrefoil.schema/QuatrefoilPlugin
            .ui $ fn (self)
              fn-type $ Fn ViewPlugin $ -> RenderTree
              :tree self
          :schema $ quote Impl
        'bind-states-op $ %{} 'CodeEntry
          :doc "|Wrap a DispatchFn so cursor updates are routed through a named state action tag (such as :states) while Tag actions pass through."
          :code $ quote $ defn bind-states-op (d! op)
            fn (target value)
              fn-type $ Fn DispatchTarget (JsNullish StateValue) (-> Unit) (:features :io :js-ffi :state)
              match target
                (List cursor)
                  let
                      cursor-value $ map cursor $ fn (k)
                        fn-type $ Fn Tag $ -> (JsNullish StateValue)
                        , k
                      pair $ assert-type ([] cursor-value value)
                        List $ JsNullish StateValue
                    d! op pair
                (Tag action) (d! action value)
          :schema $ quote $ Fn DispatchFn Tag (-> DispatchFn) (:features :js-ffi)
        'dispatch-state! $ %{} 'CodeEntry
          :doc "|Dispatch a local cursor state update through a Quatrefoil DispatchFn."
          :code $ quote $ defn dispatch-state! (d! cursor value) (d! cursor value)
          :schema $ quote $ Fn DispatchFn (List Tag) (JsNullish StateValue) (-> Unit) (:features :io :js-ffi :state)
        'render-plugin $ %{} 'CodeEntry
          :doc "|Project any QuatrefoilPlugin into its RenderTree via static monomorphization."
          :code $ quote $ defn render-plugin (plugin) (.ui plugin)
          :schema $ quote $ Fn P (-> RenderTree) (:generics P)
            :where $ P QuatrefoilPlugin
          :tests $ [] $ %{} 'TestEntry (:name |object3d-transformable-and-plugin-ui)
            :code $ quote $ let
                mat $ assert-type
                  {} (:kind :mesh-lambert) (:color 0x33aa77) (:opacity 0.9)
                  Map Tag MaterialValue
                base $ quatrefoil.alias/create-element :sphere ({}) ([])
                transformed $ -> base
                  .at-pos $ [] 0 2 0
                  .with-rotation $ [] 0 1.5 0
                  .with-scale $ [] 1.5 1.5 1.5
                  .with-material mat
                plugin $ ViewPlugin :tree transformed
                rendered $ render-plugin plugin
                boxed $ dyn:box plugin quatrefoil.schema/QuatrefoilPlugin
                dyn-rendered $ .ui boxed
              assert=
                Some $ [] 0 2 0
                :position transformed
              assert=
                Some $ [] 0 1.5 0
                :rotation transformed
              assert=
                Some $ [] 1.5 1.5 1.5
                :scale transformed
              assert= mat $ :material transformed
              assert= transformed rendered
              assert= transformed dyn-rendered
        'use-number $ %{} 'CodeEntry
          :doc "|Create a Number SceneStateSlot at (>> states key)."
          :code $ quote $ defn use-number (states key default)
            use-state states key default
              fn (raw)
                fn-type $ Fn (JsNullish StateValue) (-> Number) (:features :js-ffi)
                if (js-present? raw)
                  match raw
                    (Number v) v
                    _ default
                  , default
              fn (v)
                fn-type $ Fn Number $ -> (JsNullish StateValue)
                , v
          :schema $ quote $ Fn StateMap Tag Number
            -> $ SceneStateSlot Number
            :features :js-ffi
        'use-state $ %{} 'CodeEntry
          :doc "|Create a typed SceneStateSlot<S> at (>> states key) with explicit StateValue decoder and encoder."
          :code $ quote $ defn use-state (states key default decode encode)
            let
                branch $ >> states key
                cursor $ state-tags-or branch :cursor $ [] key
                current $ match (get branch :data)
                  (:some raw) (decode raw)
                  (:none) default
              SceneStateSlot :value current :default default :cursor cursor :encode encode
          :schema $ quote $ Fn StateMap Tag S
            Fn (JsNullish StateValue) (-> S) (:features :js-ffi)
            Fn S $ -> $ JsNullish StateValue
            -> $ SceneStateSlot S
            :generics S
            :features :js-ffi
        'use-toggle $ %{} 'CodeEntry
          :doc "|Create a Bool SceneStateSlot at (>> states key)."
          :code $ quote $ defn use-toggle (states key default)
            use-state states key default
              fn (raw)
                fn-type $ Fn (JsNullish StateValue) (-> Bool) (:features :js-ffi)
                if (js-present? raw)
                  match raw
                    (Bool v) v
                    _ default
                  , default
              fn (v)
                fn-type $ Fn Bool $ -> (JsNullish StateValue)
                , v
          :schema $ quote $ Fn StateMap Tag Bool
            -> $ SceneStateSlot Bool
            :features :js-ffi
          :tests $ [] $ %{} 'TestEntry (:name |scene-state-slot-toggle-and-number)
            :code $ quote $ let
                *store $ assert-type
                  ref $ assert-type
                    {} $ :states $ {}
                    , StateMap
                  Ref StateMap
                raw-d! $ fn (target value)
                  fn-type $ Fn DispatchTarget (JsNullish StateValue) (-> Unit) (:features :io :js-ffi :state)
                  match target
                    (Tag op)
                      if (= op :states)
                        do (swap! *store quatrefoil.cursor/update-states value) &unit
                        , &unit
                    (List cursor)
                      let
                          cursor-value $ map cursor $ fn (k)
                            fn-type $ Fn Tag $ -> (JsNullish StateValue)
                            , k
                          pair $ assert-type ([] cursor-value value)
                            List $ JsNullish StateValue
                        swap! *store quatrefoil.cursor/update-states pair
                        , &unit
                d! $ bind-states-op raw-d! :states
                states0 $ quatrefoil.util.core/state-map-or @*store :states $ {}
                toggle0 $ use-toggle states0 :visible false
              assert= false $ .get toggle0
              assert= ([] :visible) (.cursor toggle0)
              .set! toggle0 d! true
              let
                  states1 $ quatrefoil.util.core/state-map-or @*store :states $ {}
                  toggle1 $ use-toggle states1 :visible false
                assert= true $ .get toggle1
                .update! toggle1 d! $ fn (v)
                  fn-type $ Fn Bool $ -> Bool
                  not v
              let
                  states2 $ quatrefoil.util.core/state-map-or @*store :states $ {}
                  toggle2 $ use-toggle states2 :visible false
                assert= false $ .get toggle2
                .set! toggle2 d! true
                .reset! toggle2 d!
              let
                  states3 $ quatrefoil.util.core/state-map-or @*store :states $ {}
                  toggle3 $ use-toggle states3 :visible false
                  num0 $ use-number states3 :speed 1.5
                assert= false $ .get toggle3
                assert= 1.5 $ .get num0
                .update! num0 d! $ fn (n)
                  fn-type $ Fn Number $ -> Number
                  &+ n 2.5
              let
                  states4 $ quatrefoil.util.core/state-map-or @*store :states $ {}
                  num1 $ use-number states4 :speed 1.5
                assert= 4 $ .get num1
                .reset! num1 d!
              let
                  states5 $ quatrefoil.util.core/state-map-or @*store :states $ {}
                  num2 $ use-number states5 :speed 1.5
                assert= 1.5 $ .get num2
        'use-vec3 $ %{} 'CodeEntry
          :doc "|Create a 3D [x y z] (List Number) SceneStateSlot at (>> states key), decoding both 3-element lists and quaternion V3 values."
          :code $ quote $ defn use-vec3 (states key default)
            use-state states key default
              fn (raw)
                fn-type $ Fn (JsNullish StateValue)
                  -> $ List Number
                  :features :js-ffi
                if (js-present? raw)
                  match raw
                    (quaternion.vector/V3 vec)
                      match vec $
                        :v3 x y z
                        [] x y z
                    (List xs)
                      if
                        = 3 $ count xs
                        map xs $ fn (x)
                          if (js-present? x)
                            match x
                              (Number n) n
                              _ 0
                            , 0
                        , default
                    _ default
                  , default
              fn (v)
                fn-type $ Fn (List Number)
                  -> $ JsNullish StateValue
                map v $ fn (n)
                  fn-type $ Fn Number $ -> (JsNullish StateValue)
                  , n
          :schema $ quote $ Fn StateMap Tag (List Number)
            -> $ SceneStateSlot $ List Number
            :features :js-ffi
          :tests $ [] $ %{} 'TestEntry (:name |vec3-slot-updates-and-decodes-v3)
            :code $ quote $ let
                *store $ assert-type
                  ref $ assert-type
                    {} $ :states $ {}
                    , StateMap
                  Ref StateMap
                d! $ fn (target value)
                  fn-type $ Fn DispatchTarget (JsNullish StateValue) (-> Unit) (:features :io :js-ffi :state)
                  match target
                    (List cursor)
                      let
                          cursor-value $ map cursor $ fn (k)
                            fn-type $ Fn Tag $ -> (JsNullish StateValue)
                            , k
                          pair $ assert-type ([] cursor-value value)
                            List $ JsNullish StateValue
                        swap! *store quatrefoil.cursor/update-states pair
                        , &unit
                    (Tag _op) &unit
                states0 $ quatrefoil.util.core/state-map-or @*store :states $ {}
                pos0 $ use-vec3 states0 :pos $ [] 0 1 0
              assert= ([] 0 1 0) (.get pos0)
              assert= ([] :pos) (.cursor pos0)
              .set! pos0 d! $ [] 3 4 5
              let
                  states1 $ quatrefoil.util.core/state-map-or @*store :states $ {}
                  pos1 $ use-vec3 states1 :pos $ [] 0 1 0
                assert= ([] 3 4 5) (.get pos1)
                dispatch-state! d! (.cursor pos1) (quaternion.vector/v3 7 8 9)
              let
                  states2 $ quatrefoil.util.core/state-map-or @*store :states $ {}
                  pos2 $ use-vec3 states2 :pos $ [] 0 1 0
                assert= ([] 7 8 9) (.get pos2)
                .reset! pos2 d!
              let
                  states3 $ quatrefoil.util.core/state-map-or @*store :states $ {}
                  pos3 $ use-vec3 states3 :pos $ [] 0 1 0
                assert= ([] 0 1 0) (.get pos3)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.hooks $ :require
          quatrefoil.core :refer $ >>
          quatrefoil.schema :refer $ DispatchFn DispatchTarget MaterialValue Object3DTransformable QuatrefoilPlugin RenderTree Shape StateMap StateValue Vec3Value
          quatrefoil.util.core :refer $ state-tags-or
    'quatrefoil.math $ %{} 'FileEntry
      :defs $ {} $ 'rand-around
        %{} 'CodeEntry
          :code $ quote $ defn rand-around (base x)
            let
                rand-fn $ js-cast rand $ Fn Number (-> Number)
              + base (rand-fn x) (* -0.5 x)
          :schema $ quote $ Fn Number Number (-> Number) (:features :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.math $ :require (|three :as THREE)
          |@calcit/std :refer $ rand
    'quatrefoil.schema $ %{} 'FileEntry
      :defs $ {}
        'AttributeValue $ %{} 'CodeEntry
          :code $ quote $ defunion AttributeValue String Tag Symbol Number Bool (List Number)
          :schema $ quote UnionDef
        'ClickHandler $ %{} 'CodeEntry $ :code
          quote $ deftype ClickHandler $ Fn js-ffi.browser/EventHost quatrefoil.schema/DispatchFn (-> Unit) (:features :io :js-ffi :state)
        'Component $ %{} 'CodeEntry
          :doc "|A named component wrapping an optional render tree. Use defcomp to convert an empty body result to Option :none."
          :code $ quote $ defstruct Component (:name Symbol)
            :tree $ Option quatrefoil.schema/RenderTree
          :schema $ quote StructDef
        'ControlHandler $ %{} 'CodeEntry $ :code
          quote $ deftype ControlHandler $ Fn (List Number) (List Number) Number quatrefoil.schema/DispatchFn (-> Unit) (:features :io :js-ffi :state)
        'CurveFn $ %{} 'CodeEntry
          :code $ quote $ defenum CurveFn (:parametric quatrefoil.schema/ParametricFn) (:tube quatrefoil.schema/TubePointsFn)
          :schema $ quote EnumDef
        'DispatchFn $ %{} 'CodeEntry $ :code
          quote $ deftype DispatchFn $ Fn quatrefoil.schema/DispatchTarget (JsNullish quatrefoil.schema/StateValue) (-> Unit) (:features :io :js-ffi :state)
        'DispatchTarget $ %{} 'CodeEntry
          :code $ quote $ defunion DispatchTarget Tag (List Tag)
          :schema $ quote UnionDef
        'EventHandler $ %{} 'CodeEntry
          :code $ quote $ defenum EventHandler (:click quatrefoil.schema/ClickHandler) (:control quatrefoil.schema/ControlHandler) (:gamepad quatrefoil.schema/GamepadHandler)
          :schema $ quote EnumDef
        'GamepadEventInfo $ %{} 'CodeEntry
          :code $ quote $ defstruct GamepadEventInfo (:v1 Number) (:v2 Number) (:a Bool) (:b Bool) (:dx Number) (:dy Number) (:rotation quaternion.vector/V3) (:forward quaternion.vector/V3) (:upward quaternion.vector/V3) (:rightward quaternion.vector/V3)
          :schema $ quote StructDef
        'GamepadHandler $ %{} 'CodeEntry $ :code
          quote $ deftype GamepadHandler $ Fn quatrefoil.schema/GamepadEventInfo Number quatrefoil.schema/DispatchFn (-> Unit) (:features :io :js-ffi :state)
        'MaterialValue $ %{} 'CodeEntry
          :code $ quote $ defunion MaterialValue String Tag Symbol Number Bool (List Number) (Map Tag quatrefoil.schema/UniformValue)
          :schema $ quote UnionDef
        'Object3DTransformable $ %{} 'CodeEntry
          :doc "|Fluent immutable 3D scene transform and material modifiers for Object3D elements."
          :code $ quote $ deftrait Object3DTransformable
            .at-pos $ Fn Self quatrefoil.schema/Vec3Value $ -> Self
            .with-rotation $ Fn Self (List Number) (-> Self)
            .with-scale $ Fn Self quatrefoil.schema/Vec3Value $ -> Self
            .with-material $ Fn Self (Map Tag quatrefoil.schema/MaterialValue) (-> Self)
          :schema $ quote Trait
        'ParametricFn $ %{} 'CodeEntry $ :code
          quote $ deftype ParametricFn $ Fn Number Number (Option quatrefoil.schema/PropValue)
            -> $ List Number
        'PropItem $ %{} 'CodeEntry
          :code $ quote $ defunion PropItem String Tag Symbol Number Bool quaternion.vector/V3 quatrefoil.schema/ShapePathCommand (List Number)
          :schema $ quote UnionDef
        'PropValue $ %{} 'CodeEntry
          :code $ quote $ defunion PropValue String Tag Symbol Number Bool quaternion.vector/V3 quaternion.core/Quaternion quatrefoil.schema/ShapePathCommand quatrefoil.schema/CurveFn quatrefoil.schema/EventHandler (List quatrefoil.schema/PropValue) (Map Tag quatrefoil.schema/PropValue)
          :schema $ quote UnionDef
        'QuatrefoilPlugin $ %{} 'CodeEntry
          :doc "|Uniform 3D view projection trait for reusable Quatrefoil gizmos, controls, and stateful plugins. Object-safe for (Dyn QuatrefoilPlugin)."
          :code $ quote $ deftrait QuatrefoilPlugin
            .ui $ Fn Self $ -> quatrefoil.schema/RenderTree
          :schema $ quote Trait
        'RenderTree $ %{} 'CodeEntry
          :doc "|A render root may be a component or a concrete shape."
          :code $ quote $ defunion RenderTree Component Shape
          :schema $ quote UnionDef
        'SceneChange $ %{} 'CodeEntry
          :code $ quote $ defenum SceneChange
            :add-material $ Map Tag quatrefoil.schema/MaterialValue
            :update-material $ Map Tag quatrefoil.schema/MaterialValue
            :remove-material $ Set Tag
            :replace-material $ Map Tag quatrefoil.schema/MaterialValue
            :remove-children $ Set Number
            :add-children $ Set $ Tuple Number (JsNullish quatrefoil.schema/Shape)
            :add-element quatrefoil.schema/RenderTree
            :remove-element
            :replace-element $ JsNullish quatrefoil.schema/Shape
            :change-position quatrefoil.schema/Vec3Value
            :change-rotation $ List Number
            :change-scale quatrefoil.schema/Vec3Value
            :change-attributes $ List $ Map Tag quatrefoil.schema/AttributeValue
            :add-events $ Set Tag
            :remove-events $ Set Tag
          :schema $ quote EnumDef
        'ScenePatch $ %{} 'CodeEntry
          :code $ quote $ defstruct ScenePatch
            :coord $ List Number
            :change quatrefoil.schema/SceneChange
          :schema $ quote StructDef
        'Shape $ %{} 'CodeEntry
          :code $ quote $ defstruct Shape (:impls Object3DTransformable) (:name Tag)
            :params $ Map Tag quatrefoil.schema/PropValue
            :position $ Option quatrefoil.schema/Vec3Value
            :scale $ Option quatrefoil.schema/Vec3Value
            :rotation $ Option $ List Number
            :material $ Map Tag quatrefoil.schema/MaterialValue
            :event $ Map Tag quatrefoil.schema/EventHandler
            :attributes $ List $ Map Tag quatrefoil.schema/AttributeValue
            :children $ Map Number quatrefoil.schema/RenderTree
          :schema $ quote StructDef
        'ShapeObject3DTransformable $ %{} 'CodeEntry
          :code $ quote $ defimpl Shape Object3DTransformable
            .at-pos $ fn (self pos)
              fn-type $ Fn Shape Vec3Value $ -> Shape
              assoc self :position $ Some pos
            .with-rotation $ fn (self rot)
              fn-type $ Fn Shape (List Number) (-> Shape)
              assoc self :rotation $ Some rot
            .with-scale $ fn (self sc)
              fn-type $ Fn Shape Vec3Value $ -> Shape
              assoc self :scale $ Some sc
            .with-material $ fn (self mat)
              fn-type $ Fn Shape (Map Tag MaterialValue) (-> Shape)
              assoc self :material mat
          :schema $ quote Impl
        'ShapePathCommand $ %{} 'CodeEntry
          :code $ quote $ defenum ShapePathCommand (:move-to Number Number) (:line-to Number Number) (:quadratic-curve-to Number Number Number Number) (:bezier-curve-to Number Number Number Number Number Number)
          :schema $ quote EnumDef
        'StateKey $ %{} 'CodeEntry
          :code $ quote $ defunion StateKey Tag Number String
          :schema $ quote UnionDef
        'StateMap $ %{} 'CodeEntry $ :code
          quote $ deftype StateMap $ Map quatrefoil.schema/StateKey (JsNullish quatrefoil.schema/StateValue)
        'StateValue $ %{} 'CodeEntry
          :code $ quote $ defunion StateValue Bool Number String Tag Symbol quaternion.vector/V3
            List $ JsNullish quatrefoil.schema/StateValue
            Map quatrefoil.schema/StateKey $ JsNullish quatrefoil.schema/StateValue
          :schema $ quote UnionDef
        'TubePointsFn $ %{} 'CodeEntry $ :code
          quote $ deftype TubePointsFn $ Fn Number quatrefoil.schema/PropValue
            -> $ List Number
        'UniformValue $ %{} 'CodeEntry
          :code $ quote $ defunion UniformValue String Tag Symbol Number Bool (List Number)
          :schema $ quote UnionDef
        'Vec3Value $ %{} 'CodeEntry
          :doc "|A position/scale representation: a quaternion V3 or a Number List. read-vec3 checks exactly three components; this representation union alone does not prove cardinality."
          :code $ quote $ defunion Vec3Value quaternion.vector/V3 (List Number)
          :schema $ quote UnionDef
        'comp? $ %{} 'CodeEntry
          :code $ quote $ defn comp? (x)
            match x
              (Component _) true
              (Shape _) false
          :schema $ quote $ Fn RenderTree (-> Bool)
        'component-tree $ %{} 'CodeEntry
          :doc "|Expose the inner node in the renderer’s existing nullable tree representation."
          :code $ quote $ defn component-tree (component)
            match (:tree component)
              (:some tree) tree
              (:none) (quatrefoil.globals/empty-nullish)
          :schema $ quote $ Fn Component
            -> $ JsNullish RenderTree
            :features :js-ffi
        'shape? $ %{} 'CodeEntry
          :code $ quote $ defn shape? (x)
            match x
              (Shape _) true
              (Component _) false
          :schema $ quote $ Fn RenderTree (-> Bool)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.schema
    'quatrefoil.util.core $ %{} 'FileEntry
      :defs $ {}
        '=seq? $ %{} 'CodeEntry
          :code $ quote $ defn =seq? (xs ys)
            let
                xs-empty? $ empty? xs
                ys-empty? $ empty? ys
              if xs-empty? ys-empty? $ if ys-empty? false $ if
                identical? (first xs) (first ys)
                recur (rest xs) (rest ys)
                , false
          :schema $ quote $ Fn (List T) (List T) (-> Bool) (:generics T)
        'JsIterableHost $ %{} 'CodeEntry
          :code $ quote $ deftrait JsIterableHost
            .forEach $ Fn Self
              Fn JsObject Number JsObject (-> Unit) (:features :io :js-ffi :state)
              -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'ObjectChildrenHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ObjectChildrenHost (:children 'quatrefoil.util.core/JsIterableHost)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'ReachableObjectHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ReachableObjectHost
            .reachBy $ Fn Self Number $ -> JsObject
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'WindowMetricsHost $ %{} 'CodeEntry
          :code $ quote $ deftrait WindowMetricsHost (:innerWidth 'Number) (:innerHeight 'Number) (:devicePixelRatio 'Number)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'collect-children $ %{} 'CodeEntry
          :code $ quote $ defn collect-children (element collect!)
            .forEach
                js-cast element ObjectChildrenHost
                , :children
              fn (child idx _)
                fn-type $ Fn JsObject Number JsObject (-> Unit) (:features :io :js-ffi :state)
                collect! child
                collect-children child collect!
            , &unit
          :schema $ quote $ Fn JsObject
            Fn JsObject (-> Unit) (:features :io :js-ffi :state)
            -> Unit
            :features :io :js-ffi :state
        'ffi-object $ %{} 'CodeEntry
          :code $ quote $ defn ffi-object (value) value
          :schema $ quote $ Fn JsObject (-> JsObject) (:features :js-ffi)
        'field-option $ %{} 'CodeEntry
          :doc "|Read a field of an untyped map as an Option: a nil map, a missing key and a nil value are all none."
          :code $ quote $ defn field-option (value key) (get value key)
          :schema $ quote $ Fn (Map K V) K
            -> $ Option V
            :generics K V
        'field-or $ %{} 'CodeEntry
          :doc "|Read a field of an untyped map, or default when the map is nil, the key is missing or the value is nil."
          :code $ quote $ defn field-or (value key default)
            match (get value key)
              (:some field-value) field-value
              (:none) default
          :schema $ quote $ Fn (Map K V) K V (-> V) (:generics K V)
        'find-element $ %{} 'CodeEntry
          :code $ quote $ defn find-element (tree coord)
            if (js-present? tree)
              match tree
                (quatrefoil.schema/Component component)
                  recur (quatrefoil.schema/component-tree component) coord
                (quatrefoil.schema/Shape shape)
                  match (first coord)
                    (:none) shape
                    (:some cursor)
                      match
                        get (:children shape) cursor
                        (:some child)
                          recur child $ rest coord
                        (:none) (quatrefoil.globals/empty-nullish)
              if (empty? coord) (quatrefoil.globals/empty-nullish)
                raise $ str "|[quatrefoil] missing field " :children
          :schema $ quote $ Fn (JsNullish quatrefoil.schema/RenderTree) (List Number)
            -> $ JsNullish Shape
            :features :js-ffi
        'prop-bool-or $ %{} 'CodeEntry
          :code $ quote $ defn prop-bool-or (m k default)
            match (get m k)
              (:some v)
                match v
                  (Bool b) b
                  _ default
              (:none) default
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) Tag Bool (-> Bool)
        'prop-list-or $ %{} 'CodeEntry
          :code $ quote $ defn prop-list-or (m k default)
            match (get m k)
              (:some v)
                match v
                  (List xs) xs
                  _ default
              (:none) default
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) Tag (List quatrefoil.schema/PropValue)
            -> $ List quatrefoil.schema/PropValue
        'prop-number-or $ %{} 'CodeEntry
          :code $ quote $ defn prop-number-or (m k default)
            match (get m k)
              (:some v)
                match v
                  (Number n) n
                  _ default
              (:none) default
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) Tag Number (-> Number)
        'prop-numbers-or $ %{} 'CodeEntry
          :code $ quote $ defn prop-numbers-or (m k default)
            match (get m k)
              (:some v)
                match v
                  (List xs)
                    map xs $ fn (x)
                      match x
                        (Number n) n
                        _ 0
                  _ default
              (:none) default
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) Tag (List Number)
            -> $ List Number
        'prop-string-or $ %{} 'CodeEntry
          :code $ quote $ defn prop-string-or (m k default)
            match (get m k)
              (:some v)
                match v
                  (String s) s
                  _ default
              (:none) default
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) Tag String (-> String)
        'prop-tag-or $ %{} 'CodeEntry
          :code $ quote $ defn prop-tag-or (m k default)
            match (get m k)
              (:some v)
                match v
                  (Tag t) t
                  _ default
              (:none) default
          :schema $ quote $ Fn (Map Tag quatrefoil.schema/PropValue) Tag Tag (-> Tag)
        'purify-tree $ %{} 'CodeEntry
          :code $ quote $ defn purify-tree (tree)
            if (js-nullish? tree) (quatrefoil.globals/empty-nullish)
              match tree
                (quatrefoil.schema/Component component)
                  recur $ quatrefoil.schema/component-tree component
                (quatrefoil.schema/Shape shape)
                  assoc shape :children $ filter-map-kv (:children shape)
                    fn (key child)
                      let
                          purified $ purify-tree child
                        if (js-present? purified) (MapEntryDecision :keep key purified) (MapEntryDecision :drop)
          :schema $ quote $ Fn (JsNullish quatrefoil.schema/RenderTree)
            -> $ JsNullish Shape
            :features :js-ffi
        'reach-object3d $ %{} 'CodeEntry
          :code $ quote $ defn reach-object3d (object3d coord)
            match (first coord)
              (:none) object3d
              (:some cursor)
                let
                    next $ .reachBy
                      js-cast object3d $ quote quatrefoil.util.core/ReachableObjectHost
                      , cursor
                  if (js-present? next)
                    recur next $ rest coord
                    raise $ str "|reach-object3d: missing child at " cursor
          :schema $ quote $ Fn JsObject (List Number) (-> JsObject) (:features :js-ffi)
        'read-render-tree $ %{} 'CodeEntry
          :doc "|Check a child from the legacy scene Map without reifying or erasing its nominal definition."
          :code $ quote $ defn read-render-tree (value) value
          :schema $ quote $ Fn (JsNullish quatrefoil.schema/RenderTree)
            -> $ JsNullish quatrefoil.schema/RenderTree
            :features :js-ffi
        'require-decoded $ %{} 'CodeEntry
          :code $ quote $ defn require-decoded (result)
            match result
              (:ok value) value
              (:err message) (raise message)
          :schema $ quote $ Fn (Result T String) (-> T) (:generics T)
        'require-field $ %{} 'CodeEntry
          :doc "|Read a field of an untyped map that must be present; a nil map, a missing key or a nil value raises with the field name."
          :code $ quote $ defn require-field (value key)
            match (get value key)
              (:some field-value) field-value
              (:none)
                raise $ str "|missing required field: " key
          :schema $ quote $ Fn (Map K V) K (-> V) (:generics K V)
        'scale-zero $ %{} 'CodeEntry
          :code $ quote $ defn scale-zero (x)
            if (&= 0 x) 0.01 x
          :schema $ quote $ Fn Number (-> Number)
        'state-bool-or $ %{} 'CodeEntry
          :code $ quote $ defn state-bool-or (m k default)
            match (get m k)
              (:some v)
                if (js-present? v)
                  match v
                    (Bool b) b
                    _ default
                  , default
              (:none) default
          :schema $ quote $ Fn quatrefoil.schema/StateMap quatrefoil.schema/StateKey Bool (-> Bool) (:features :js-ffi)
        'state-map-or $ %{} 'CodeEntry
          :code $ quote $ defn state-map-or (m k default)
            match (get m k)
              (:some v)
                if (js-present? v)
                  match v
                    (Map sub) sub
                    _ default
                  , default
              (:none) default
          :schema $ quote $ Fn quatrefoil.schema/StateMap quatrefoil.schema/StateKey quatrefoil.schema/StateMap (-> quatrefoil.schema/StateMap) (:features :js-ffi)
        'state-number-or $ %{} 'CodeEntry
          :code $ quote $ defn state-number-or (m k default)
            match (get m k)
              (:some v)
                if (js-present? v)
                  match v
                    (Number n) n
                    _ default
                  , default
              (:none) default
          :schema $ quote $ Fn quatrefoil.schema/StateMap quatrefoil.schema/StateKey Number (-> Number) (:features :js-ffi)
        'state-numbers-or $ %{} 'CodeEntry
          :code $ quote $ defn state-numbers-or (m k default)
            match (get m k)
              (:some v)
                if (js-present? v)
                  match v
                    (List xs)
                      map xs $ fn (x)
                        if (js-present? x)
                          match x
                            (Number n) n
                            _ 0
                          , 0
                    _ default
                  , default
              (:none) default
          :schema $ quote $ Fn quatrefoil.schema/StateMap quatrefoil.schema/StateKey (List Number)
            -> $ List Number
            :features :js-ffi
        'state-string-or $ %{} 'CodeEntry
          :code $ quote $ defn state-string-or (m k default)
            match (get m k)
              (:some v)
                if (js-present? v)
                  match v
                    (String s) s
                    _ default
                  , default
              (:none) default
          :schema $ quote $ Fn quatrefoil.schema/StateMap quatrefoil.schema/StateKey String (-> String) (:features :js-ffi)
        'state-tag-or $ %{} 'CodeEntry
          :code $ quote $ defn state-tag-or (m k default)
            match (get m k)
              (:some v)
                if (js-present? v)
                  match v
                    (Tag t) t
                    _ default
                  , default
              (:none) default
          :schema $ quote $ Fn quatrefoil.schema/StateMap quatrefoil.schema/StateKey Tag (-> Tag) (:features :js-ffi)
        'state-tags-or $ %{} 'CodeEntry
          :code $ quote $ defn state-tags-or (m k default)
            match (get m k)
              (:some v)
                if (js-present? v)
                  match v
                    (List xs)
                      map xs $ fn (x)
                        if (js-present? x)
                          match x
                            (Tag t) t
                            _ :unknown
                          , :unknown
                    _ default
                  , default
              (:none) default
          :schema $ quote $ Fn quatrefoil.schema/StateMap quatrefoil.schema/StateKey (List Tag)
            -> $ List Tag
            :features :js-ffi
        'window-metrics $ %{} 'CodeEntry
          :code $ quote $ defn window-metrics () (js-cast js/window WindowMetricsHost)
          :schema $ quote $ Fn (-> WindowMetricsHost) (:features :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns quatrefoil.util.core $ :require
          quatrefoil.schema :refer $ Component Shape comp? shape?
