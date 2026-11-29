' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition
' juses BasicProfileActionScriptCondition AlwaysActionScriptConditionInterface LogUtil AlwaysActionScriptConditionJPanel DomSearchHelper AlwaysActionScriptConditionData Node Exception NodeList DomNodeHelper JBoolean StdUtil HashMap ModDomHelper Document JLong

Type AlwaysActionScriptCondition Extends BasicProfileActionScriptCondition Implements AlwaysActionScriptConditionInterface
    ' logUtil is the field of BasicProfileActionScriptCondition
    Field alwaysActionScriptConditionJPanel_AlwaysActionScriptCondition_t:AlwaysActionScriptConditionJPanel
    Field isOn_AlwaysActionScriptCondition:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AlwaysActionScriptCondition()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_AlwaysActionScriptCondition:AlwaysActionScriptCondition(node_l:Node)
        Self.jinit_BasicProfileActionScriptCondition(AlwaysActionScriptCondition_S.jc().NAME, node_l)
        Self.jfields_AlwaysActionScriptCondition()
        Local actionNode:Node = DomSearchHelper_S.getNode(AlwaysActionScriptConditionData_S.jc().NAME, node_l.getChildNodes())
        If actionNode <> Null Then
            Local nodeList_l:NodeList = actionNode.getChildNodes()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < nodeList_l.getLength()
                Local childNode:Node = nodeList_l.item(index)
                If childNode.getNodeName().compareTo(AlwaysActionScriptConditionData_S.jc().IS_ON) = 0 Then
                    Local booleanString:String = DomNodeHelper_S.getTextNodeValue(childNode)
                    Self.setIsOn(New JBoolean.jinit_JBoolean(booleanString).booleanValue())
                Else
                    Throw New Exception.jinit_Exception("Action Script Condition Unknown Node")
                End If
                    index :+ 1
                Wend
            End If
        Else
            Throw New Exception.jinit_Exception("Action Script Condition Node Null")
        End If
        Self.init()
        Return Self
    End Method
    

    Method jinit_AlwaysActionScriptCondition:AlwaysActionScriptCondition()
        Self.jinit_BasicProfileActionScriptCondition(AlwaysActionScriptCondition_S.jc().NAME)
        Self.jfields_AlwaysActionScriptCondition()
        Self.init()
        Return Self
    End Method
    

    Method init()
        Self.alwaysActionScriptConditionJPanel_AlwaysActionScriptCondition_t = New AlwaysActionScriptConditionJPanel.jinit_AlwaysActionScriptConditionJPanel(Self)
    End Method
    

    Method isIsOn:Int()
        Return Self.isOn_AlwaysActionScriptCondition
    End Method
    

    Method setIsOn(isOn:Int)
        Self.isOn_AlwaysActionScriptCondition = isOn
    End Method
    

    Method showDialog()
        Self.alwaysActionScriptConditionJPanel_AlwaysActionScriptCondition_t.getAlwaysActionJDialog().setVisible(True)
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(AlwaysActionScriptConditionData_S.jc().IS_ON, JBoolean_S.toString(Self.isIsOn()))
        Self.logUtil_t.putF("HashMap: " + hashMap_l.toString(), Self, "toHashMap()")
        Return hashMap_l
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = Super.toXmlNode(document_l)
        node_l.appendChild(ModDomHelper_S.createNodeWithValueNodes(document_l, AlwaysActionScriptConditionData_S.jc().NAME, Self.toHashMap()))
        Return node_l
    End Method
    

    Method shouldProcess:Int(frame:JLong)
        If Self.isIsOn() Then
            Return Super.shouldProcess(frame)
        End If
        Return False
    End Method
    

    Method log()
        Self.logUtil_t.putF("Is On: " + JR.bstr(Self.isIsOn()), Self, "log")
    End Method
End Type

Type AlwaysActionScriptCondition_S
    Global jinst:AlwaysActionScriptCondition_S
    Field NAME:String

    Function jc:AlwaysActionScriptCondition_S()
        If jinst = Null Then
            jinst = New AlwaysActionScriptCondition_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "Always On/Off"
    End Method
End Type

