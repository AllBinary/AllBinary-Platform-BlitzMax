' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition
' juses BasicProfileActionScriptCondition TimeIntervalActionScriptConditionInterface LogUtil TimeIntervalActionScriptConditionJPanel TimeDelayHelper DomSearchHelper TimeIntervalActionScriptConditionData Node Exception NodeList DomNodeHelper JInteger StdUtil HashMap ModDomHelper Document JLong

Type TimeIntervalActionScriptCondition Extends BasicProfileActionScriptCondition Implements TimeIntervalActionScriptConditionInterface
    ' logUtil is the field of BasicProfileActionScriptCondition
    Field timeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptCondition_t:TimeIntervalActionScriptConditionJPanel
    Field timeHelper_TimeIntervalActionScriptCondition:TimeDelayHelper

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TimeIntervalActionScriptCondition()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TimeIntervalActionScriptCondition:TimeIntervalActionScriptCondition(node_l:Node)
        Self.jinit_BasicProfileActionScriptCondition(TimeIntervalActionScriptCondition_S.jc().NAME, node_l)
        Self.jfields_TimeIntervalActionScriptCondition()
        Local actionNode:Node = DomSearchHelper_S.getNode(TimeIntervalActionScriptConditionData_S.jc().NAME, node_l.getChildNodes())
        If actionNode <> Null Then
            Local nodeList_l:NodeList = actionNode.getChildNodes()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < nodeList_l.getLength()
                Local childNode:Node = nodeList_l.item(index)
                If childNode.getNodeName().compareTo(TimeIntervalActionScriptConditionData_S.jc().TIME) = 0 Then
                    Local interval:String = DomNodeHelper_S.getTextNodeValue(childNode)
                    Self.setTimeDelayHelper(New TimeDelayHelper.jinit_TimeDelayHelper(JInteger_S.valueOf(interval)))
                Else
                    Throw New Exception.jinit_Exception("Time Interval Action Script Condition Unknown Node")
                End If
                    index :+ 1
                Wend
            End If
        Else
            Throw New Exception.jinit_Exception("Time Interval Action Script Condition Node Null")
        End If
        Self.init()
        Return Self
    End Method
    

    Method jinit_TimeIntervalActionScriptCondition:TimeIntervalActionScriptCondition()
        Self.jinit_BasicProfileActionScriptCondition(TimeIntervalActionScriptCondition_S.jc().NAME)
        Self.jfields_TimeIntervalActionScriptCondition()
        Self.setTimeDelayHelper(New TimeDelayHelper.jinit_TimeDelayHelper(0))
        Self.init()
        Return Self
    End Method
    

    Method init()
        Self.timeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptCondition_t = New TimeIntervalActionScriptConditionJPanel.jinit_TimeIntervalActionScriptConditionJPanel(Self)
    End Method
    

    Method showDialog()
        Self.timeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptCondition_t.getTimeIntervalActionJDialog().setVisible(True)
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(TimeIntervalActionScriptConditionData_S.jc().TIME, JInteger_S.toString(Self.timeHelper_TimeIntervalActionScriptCondition.delay))
        Self.logUtil_t.putF("HashMap: " + hashMap_l.toString(), Self, "toHashMap()")
        Return hashMap_l
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = Super.toXmlNode(document_l)
        node_l.appendChild(ModDomHelper_S.createNodeWithValueNodes(document_l, TimeIntervalActionScriptConditionData_S.jc().NAME, Self.toHashMap()))
        Return node_l
    End Method
    

    Method log()
        Self.logUtil_t.putF("Time Interval: " + String(Self.timeHelper_TimeIntervalActionScriptCondition.delay), Self, "log")
    End Method
    

    Method getTimeDelayHelper:TimeDelayHelper()
        Return Self.timeHelper_TimeIntervalActionScriptCondition
    End Method
    

    Method setTimeDelayHelper(timeHelper:TimeDelayHelper)
        Self.timeHelper_TimeIntervalActionScriptCondition = timeHelper
    End Method
    

    Method shouldProcess:Int(frame:JLong)
        Local timeHelper:TimeDelayHelper = Self.getTimeDelayHelper()
        If timeHelper.isTimeTNT() Then
            timeHelper.setStartTimeTNT()
            Return Super.shouldProcess(frame)
        End If
        Return False
    End Method
End Type

Type TimeIntervalActionScriptCondition_S
    Global jinst:TimeIntervalActionScriptCondition_S
    Field NAME:String

    Function jc:TimeIntervalActionScriptCondition_S()
        If jinst = Null Then
            jinst = New TimeIntervalActionScriptCondition_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "Time Interval"
    End Method
End Type

