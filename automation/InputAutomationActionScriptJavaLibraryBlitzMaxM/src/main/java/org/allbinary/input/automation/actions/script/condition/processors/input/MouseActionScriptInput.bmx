' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition.processors.input
' juses BasicProfileActionScriptInput MouseActionScriptInputInterface LogUtil Point MouseActionScriptInputJPanel DomSearchHelper MouseActionScriptInputData Node Exception NodeList DomNodeHelper JInteger StdUtil HashMap ModDomHelper Document MouseInputAutomationProcessor JLong StringMaker BooleanFactory InputEvent

Type MouseActionScriptInput Extends BasicProfileActionScriptInput Implements MouseActionScriptInputInterface
    ' logUtil is the field of BasicProfileActionScriptInput
    Field point_MouseActionScriptInput_t:Point
    Field buttons_MouseActionScriptInput:Int
    Field mouseActionScriptInputJPanel_MouseActionScriptInput_t:MouseActionScriptInputJPanel

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MouseActionScriptInput()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_MouseActionScriptInput:MouseActionScriptInput(node_l:Node)
        Self.jinit_BasicProfileActionScriptInput(MouseActionScriptInput_S.jc().NAME, node_l)
        Self.jfields_MouseActionScriptInput()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        Self.point_MouseActionScriptInput_t = New Point.jinit_Point()
        Local actionNode:Node = DomSearchHelper_S.getNode(MouseActionScriptInputData_S.jc().NAME, node_l.getChildNodes())
        If actionNode <> Null Then
            Local nodeList_l:NodeList = actionNode.getChildNodes()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < nodeList_l.getLength()
                Local childNode:Node = nodeList_l.item(index)
                If childNode.getNodeName().compareTo(MouseActionScriptInputData_S.jc().BUTTONS) = 0 Then
                    Local buttons:String = DomNodeHelper_S.getTextNodeValue(childNode)
                    Self.setButtonClicks(JInteger_S.valueOf(buttons).intValue())
                ElseIf childNode.getNodeName().compareTo(MouseActionScriptInputData_S.jc().MOVE) = 0 Then
                    Local mouseXNode:Node = DomSearchHelper_S.getNode(MouseActionScriptInputData_S.jc().MOVE_X, childNode.getChildNodes())
                    Local mouseXString:String = DomNodeHelper_S.getTextNodeValue(mouseXNode)
                    Local mouseXInteger:JInteger = JInteger_S.valueOf(mouseXString)
                    Local mouseYNode:Node = DomSearchHelper_S.getNode(MouseActionScriptInputData_S.jc().MOVE_Y, childNode.getChildNodes())
                    Local mouseYString:String = DomNodeHelper_S.getTextNodeValue(mouseYNode)
                    Local mouseYInteger:JInteger = JInteger_S.valueOf(mouseYString)
                    Local newPoint:Point = New Point.jinit_Point(mouseXInteger.intValue(), mouseYInteger.intValue())
                    Self.setPoint(newPoint)
                Else
                    Throw New Exception.jinit_Exception("Action Script Input Unknown Node")
                End If
                    index :+ 1
                Wend
            End If
        Else
            Throw New Exception.jinit_Exception("Action Script Input Node Null")
        End If
        Self.setAllowsChildren(False)
        Self.mouseActionScriptInputJPanel_MouseActionScriptInput_t = New MouseActionScriptInputJPanel.jinit_MouseActionScriptInputJPanel(Self)
        Return Self
    End Method
    

    Method jinit_MouseActionScriptInput:MouseActionScriptInput()
        Self.jinit_BasicProfileActionScriptInput(MouseActionScriptInput_S.jc().NAME)
        Self.jfields_MouseActionScriptInput()
        Self.point_MouseActionScriptInput_t = New Point.jinit_Point()
        Self.setAllowsChildren(False)
        Self.mouseActionScriptInputJPanel_MouseActionScriptInput_t = New MouseActionScriptInputJPanel.jinit_MouseActionScriptInputJPanel(Self)
        Return Self
    End Method
    

    Method setPoint(point_l:Point)
        Self.point_MouseActionScriptInput_t = point_l
    End Method
    

    Method getPoint:Point()
        Return Self.point_MouseActionScriptInput_t
    End Method
    

    Method getButtonClicks:Int()
        Return Self.buttons_MouseActionScriptInput
    End Method
    

    Method setButtonClicks(buttons:Int)
        Self.buttons_MouseActionScriptInput = buttons
    End Method
    

    Method showDialog()
        Self.mouseActionScriptInputJPanel_MouseActionScriptInput_t.getMouseActionJDialog().setVisible(True)
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(MouseActionScriptInputData_S.jc().BUTTONS, JInteger_S.toString(Self.getButtonClicks()))
        Self.logUtil_t.putF("HashMap: " + hashMap_l.toString(), Self, "toHashMap()")
        Return hashMap_l
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = Super.toXmlNode(document_l)
        Local mouseNode:Node = ModDomHelper_S.createNodeWithValueNodes(document_l, MouseActionScriptInputData_S.jc().NAME, Self.toHashMap())
        node_l.appendChild(mouseNode)
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(MouseActionScriptInputData_S.jc().MOVE_X, JInteger_S.toString(Self.getPoint().x))
        hashMap_l.put(MouseActionScriptInputData_S.jc().MOVE_Y, JInteger_S.toString(Self.getPoint().y))
        mouseNode.appendChild(ModDomHelper_S.createNodeWithValueNodes(document_l, MouseActionScriptInputData_S.jc().MOVE, hashMap_l))
        Return node_l
    End Method
    

    Method process(frame:JLong)
        MouseInputAutomationProcessor_S.process(Self)
    End Method
    

    Method log()
        Local buttonStringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        buttonStringBuffer.append("1: ")
        Local booleanFactory_l:BooleanFactory = BooleanFactory_S.getInstance()
        If (Self.getButtonClicks() & InputEvent_S.jc().BUTTON1_MASK) <> 0 Then
            buttonStringBuffer.append(booleanFactory_l.TRUE_STRING)
        Else
            buttonStringBuffer.append(booleanFactory_l.FALSE_STRING)
        End If
        buttonStringBuffer.append(" 2: ")
        If (Self.getButtonClicks() & InputEvent_S.jc().BUTTON2_MASK) <> 0 Then
            buttonStringBuffer.append(booleanFactory_l.TRUE_STRING)
        Else
            buttonStringBuffer.append(booleanFactory_l.FALSE_STRING)
        End If
        buttonStringBuffer.append(" 3: ")
        If (Self.getButtonClicks() & InputEvent_S.jc().BUTTON3_MASK) <> 0 Then
            buttonStringBuffer.append(booleanFactory_l.TRUE_STRING)
        Else
            buttonStringBuffer.append(booleanFactory_l.FALSE_STRING)
        End If
        Self.logUtil_t.putF((((("Input Type: " + Self.getInputRobotInterface().getName()) + " Point: ") + JR.str(Self.getPoint())) + " Buttons Clicked: ") + buttonStringBuffer.toString(), Self, "log")
    End Method
End Type

Type MouseActionScriptInput_S
    Global jinst:MouseActionScriptInput_S
    Field NAME:String

    Function jc:MouseActionScriptInput_S()
        If jinst = Null Then
            jinst = New MouseActionScriptInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "Mouse"
    End Method
End Type

