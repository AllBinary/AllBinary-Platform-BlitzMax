' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition.processors.input
' juses BasicProfileActionScriptProcessor ProfileActionScriptInputInterface LogUtil InputRobotInterface DomSearchHelper GenericProfileActionScriptInputData Node DomNodeHelper JInteger InputRobotFactory Exception ABHashtable Set Iterator StdUtil HashMap ModDomHelper Document StringMaker StringUtil

Type BasicProfileActionScriptInput Extends BasicProfileActionScriptProcessor Implements ProfileActionScriptInputInterface
    ' logUtil is the field of ProfileActionScriptItem
    Field inputRobotInterface_BasicProfileActionScriptInput_t:InputRobotInterface
    Field time_BasicProfileActionScriptInput:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicProfileActionScriptInput()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_BasicProfileActionScriptInput:BasicProfileActionScriptInput(label:String, node_l:Node)
        Self.jinit_BasicProfileActionScriptProcessor(label, node_l)
        Self.jfields_BasicProfileActionScriptInput()
        Self.logUtil_t.putF(Self.commonStrings_t.START + label, Self, Self.commonStrings_t.CONSTRUCTOR)
        Local actionNode:Node = DomSearchHelper_S.getNode(GenericProfileActionScriptInputData_S.jc().TYPE_, node_l.getChildNodes())
        Local inputTypeString:String = DomNodeHelper_S.getTextNodeValue(actionNode)
        Local timeNode:Node = DomSearchHelper_S.getNodeNoThrow(GenericProfileActionScriptInputData_S.jc().DELAY, node_l.getChildNodes())
        If timeNode <> Null Then
            Local delayString:String = DomNodeHelper_S.getTextNodeValue(timeNode)
            Self.setTime(JInteger_S.valueOf(delayString).intValue())
        Else
            Self.setTime(0)
        End If
        Self.setInputRobotInterface(InputRobotFactory_S.getInstance().get(inputTypeString))
        Return Self
    End Method
    

    Method jinit_BasicProfileActionScriptInput:BasicProfileActionScriptInput(label:String)
        Self.jinit_BasicProfileActionScriptProcessor(label)
        Self.jfields_BasicProfileActionScriptInput()
        Self.logUtil_t.putF(Self.commonStrings_t.START + label, Self, Self.commonStrings_t.CONSTRUCTOR)
        Local inputRobotFactory_l:InputRobotFactory = InputRobotFactory_S.getInstance()
        Local hashtable:ABHashtable = ABHashtable(inputRobotFactory_l.get())
        Local set_l:Set = hashtable.keySet()
        Local iterator_l:Iterator = set_l.iterator()
        Self.setInputRobotInterface(inputRobotFactory_l.get(String(iterator_l.next_())))
        Self.setTime(0)
        Return Self
    End Method
    

    Method getTime:Int()
        Return Self.time_BasicProfileActionScriptInput
    End Method
    

    Method setTime(time:Int)
        Self.time_BasicProfileActionScriptInput = time
    End Method
    

    Method BasicProfileActionScriptInput_toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(GenericProfileActionScriptInputData_S.jc().TYPE_, Self.getInputRobotInterface().getName())
        hashMap_l.put(GenericProfileActionScriptInputData_S.jc().DELAY, JInteger_S.toString(Self.getTime()))
        Self.logUtil_t.putF("HashMap: " + hashMap_l.toString(), Self, "toHashMap()")
        Return hashMap_l
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = ModDomHelper_S.createNodeWithValueNodes(document_l, GenericProfileActionScriptInputData_S.jc().NAME, Self.BasicProfileActionScriptInput_toHashMap())
        Return node_l
    End Method
    

    Method setInputRobotInterface(inputRobotInterface_l:InputRobotInterface)
        Self.inputRobotInterface_BasicProfileActionScriptInput_t = inputRobotInterface_l
    End Method
    

    Method getInputRobotInterface:InputRobotInterface()
        Return Self.inputRobotInterface_BasicProfileActionScriptInput_t
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Super.toString())
        stringBuffer.append(" Input Type: ")
        If Self.getInputRobotInterface() <> Null Then
            stringBuffer.append(Self.getInputRobotInterface().getName())
        Else
            stringBuffer.append(StringUtil_S.getInstance().NULL_STRING)
        End If
        stringBuffer.append(" Time: ")
        stringBuffer.appendlong(Long(Self.getTime()))
        Return stringBuffer.toString()
    End Method
End Type

Type BasicProfileActionScriptInput_S
    Global jinst:BasicProfileActionScriptInput_S

    Function jc:BasicProfileActionScriptInput_S()
        If jinst = Null Then
            jinst = New BasicProfileActionScriptInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

