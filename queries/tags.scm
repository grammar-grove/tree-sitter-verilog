(module_nonansi_header name: (simple_identifier) @name) @definition.module
(module_ansi_header name: (simple_identifier) @name) @definition.module

(interface_nonansi_header name: (simple_identifier) @name) @definition.interface
(interface_ansi_header name: (simple_identifier) @name) @definition.interface

(program_nonansi_header name: (simple_identifier) @name) @definition.module
(program_ansi_header name: (simple_identifier) @name) @definition.module

(package_declaration name: (simple_identifier) @name) @definition.module
(checker_declaration name: (simple_identifier) @name) @definition.module

(class_declaration name: (simple_identifier) @name) @definition.class
(interface_class_declaration name: (simple_identifier) @name) @definition.interface
; `covergroup extends C` declares a covergroup named `C`, the same as the one it overrides.
(covergroup_declaration
  [name: (simple_identifier) @name
   parent: (simple_identifier) @name]) @definition.class

; `parameter` and `localparam`, in a module body or a parameter port list.
(param_assignment . (simple_identifier) @name) @definition.constant

; Methods come first: the first pattern to match a name wins. A method is declared in a class, or
; outside it as `C::name`.
(class_method
  [(function_declaration (function_body_declaration name: (simple_identifier) @name))
   (task_declaration (task_body_declaration name: (simple_identifier) @name))]) @definition.method
(function_body_declaration (class_scope) name: (simple_identifier) @name) @definition.method
(task_body_declaration (class_scope) name: (simple_identifier) @name) @definition.method

(function_body_declaration name: (simple_identifier) @name) @definition.function
(task_body_declaration name: (simple_identifier) @name) @definition.function

; A DPI import declares a function or task, not a method; every other prototype is a method.
(dpi_function_proto (function_prototype name: (simple_identifier) @name)) @definition.function
(dpi_task_proto (task_prototype name: (simple_identifier) @name)) @definition.function
(function_prototype name: (simple_identifier) @name) @definition.method
(task_prototype name: (simple_identifier) @name) @definition.method

(type_declaration type_name: (simple_identifier) @name) @definition.type

(text_macro_definition
  (text_macro_name (simple_identifier) @name)) @definition.macro

(module_instantiation instance_type: (simple_identifier) @name) @reference.module

(tf_call (hierarchical_identifier (simple_identifier) @name .)) @reference.call
(method_call_body name: (simple_identifier) @name) @reference.call
(text_macro_usage (simple_identifier) @name) @reference.macro
