extends RefCounted
class_name Effect

var id: String
var name: String
var type: String
var max_stacks: int
var desc: String
var triggers: Array
var logic: Dictionary
var tag: String

func apply(target, context = {}):
    # 子类实现具体效果
    pass

func remove(target, context = {}):
    # 子类实现移除效果时的逻辑
    pass

func on_trigger(trigger_type: String, target, context = {}):
    # 子类可根据 trigger_type 实现不同触发逻辑
    pass
