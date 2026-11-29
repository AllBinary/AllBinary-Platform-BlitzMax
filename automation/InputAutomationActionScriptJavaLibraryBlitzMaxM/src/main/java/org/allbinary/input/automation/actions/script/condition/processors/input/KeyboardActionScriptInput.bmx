' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition.processors.input
' juses BasicProfileActionScriptInput KeyboardActionScriptInputInterface LogUtil KeySingletonFactory KeyEvent JInteger KeyboardActionScriptInputJPanel DomSearchHelper KeyboardActionScriptInputData Node Exception NodeList BasicArrayListD BasicArrayList DomNodeHelper JBoolean CommonLabels StringMaker KeyUtil StdUtil HashMap ModDomHelper Document KeyboardInputAutomationProcessor JLong

Type KeyboardActionScriptInput Extends BasicProfileActionScriptInput Implements KeyboardActionScriptInputInterface
    ' logUtil is the field of BasicProfileActionScriptInput
    Field keyArray_KeyboardActionScriptInput:JInteger[]
    Field keyboardActionScriptInputJPanel_KeyboardActionScriptInput_t:KeyboardActionScriptInputJPanel
    Field press_KeyboardActionScriptInput:Int
    Field release__KeyboardActionScriptInput:Int
    Field delayBetweenKeys_KeyboardActionScriptInput:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_KeyboardActionScriptInput()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.keyArray_KeyboardActionScriptInput = [JInteger(KeySingletonFactory_S.getInstance(KeyEvent_S.jc().VK_0))]
    End Method
    

    Method jinit_KeyboardActionScriptInput:KeyboardActionScriptInput(node_l:Node)
        Self.jinit_BasicProfileActionScriptInput(KeyboardActionScriptInput_S.jc().NAME, node_l)
        Self.jfields_KeyboardActionScriptInput()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        Local actionNode:Node = DomSearchHelper_S.getNode(KeyboardActionScriptInputData_S.jc().NAME, node_l.getChildNodes())
        If actionNode <> Null Then
            Local nodeList_l:NodeList = actionNode.getChildNodes()
            Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < nodeList_l.getLength()
                Local childNode:Node = nodeList_l.item(index)
                If childNode.getNodeName().startsWith(KeyboardActionScriptInputData_S.jc().KEY) Then
                    Local keyString:String = DomNodeHelper_S.getTextNodeValue(childNode)
                    vector.add(JInteger_S.valueOf(keyString))
                ElseIf childNode.getNodeName().compareTo(KeyboardActionScriptInputData_S.jc().DELAY_BETWEEN_KEYS) = 0 Then
                    Local time:String = DomNodeHelper_S.getTextNodeValue(childNode)
                    Self.setDelayBetweenKeys(JInteger_S.valueOf(time).intValue())
                ElseIf childNode.getNodeName().compareTo(KeyboardActionScriptInputData_S.jc().PRESS) = 0 Then
                    Local value:String = DomNodeHelper_S.getTextNodeValue(childNode)
                    Self.setPress(JBoolean_S.valueOf(value))
                ElseIf childNode.getNodeName().compareTo(KeyboardActionScriptInputData_S.jc().RELEASE_) = 0 Then
                    Local value:String = DomNodeHelper_S.getTextNodeValue(childNode)
                    Self.setRelease(JBoolean_S.valueOf(value))
                Else
                    Throw New Exception.jinit_Exception("Action Script Input Unknown Node")
                End If
                    index :+ 1
                Wend
            End If
            Self.setKeyArray(JInteger[](vector.toArrayType(New JInteger[vector.size()])))
        Else
            Throw New Exception.jinit_Exception("Action Script Input Node Null")
        End If
        Self.setAllowsChildren(False)
        If (Not Self.isPress()) And (Not Self.isRelease()) Then
            Self.setNormal()
        End If
        Self.keyboardActionScriptInputJPanel_KeyboardActionScriptInput_t = New KeyboardActionScriptInputJPanel.jinit_KeyboardActionScriptInputJPanel(Self)
        Return Self
    End Method
    

    Method jinit_KeyboardActionScriptInput:KeyboardActionScriptInput()
        Self.jinit_BasicProfileActionScriptInput(KeyboardActionScriptInput_S.jc().NAME)
        Self.jfields_KeyboardActionScriptInput()
        If (Not Self.isPress()) And (Not Self.isRelease()) Then
            Self.setNormal()
        End If
        Self.setAllowsChildren(False)
        Self.setTime(120)
        Self.keyboardActionScriptInputJPanel_KeyboardActionScriptInput_t = New KeyboardActionScriptInputJPanel.jinit_KeyboardActionScriptInputJPanel(Self)
        Return Self
    End Method
    

    Method getDelayBetweenKeys:Int()
        Return Self.delayBetweenKeys_KeyboardActionScriptInput
    End Method
    

    Method setDelayBetweenKeys(delayBetweenKeys:Int)
        Self.delayBetweenKeys_KeyboardActionScriptInput = delayBetweenKeys
    End Method
    

    Method isPress:Int()
        Return Self.press_KeyboardActionScriptInput
    End Method
    

    Method setPress(press:Int)
        Self.press_KeyboardActionScriptInput = press
    End Method
    

    Method isRelease:Int()
        Return Self.release__KeyboardActionScriptInput
    End Method
    

    Method setRelease(release_:Int)
        Self.release__KeyboardActionScriptInput = release_
    End Method
    

    Method isNormal:Int()
        Return (Self.isRelease() And Self.isPress())
    End Method
    

    Method setNormal()
        Self.setPress(True)
        Self.setRelease(True)
    End Method
    

    Method getKeyArray:JInteger[]()
        Return Self.keyArray_KeyboardActionScriptInput
    End Method
    

    Method setKeyArray(keyArray:JInteger[])
        If keyArray <> Null Then
            Self.logUtil_t.putF(CommonLabels_S.getInstance().START + String(keyArray.Length), Self, "setKeyArray")
        End If
        Self.keyArray_KeyboardActionScriptInput = keyArray
    End Method
    

    Method showDialog()
        Self.keyboardActionScriptInputJPanel_KeyboardActionScriptInput_t.getKeyActionJDialog().setVisible(True)
    End Method
    

    Method getText:String()
        Return Self.getText(Self.getKeyArray())
    End Method
    

    Method setText(text:String)
        Self.logUtil_t.putF(CommonLabels_S.getInstance().START + text, Self, "setText")
        Local integerArray:JInteger[] = Self.integerArrayValue(text)
        Self.setKeyArray(integerArray)
    End Method
    

    Method integerArrayValue:JInteger[](text:String)
        Self.logUtil_t.putF(CommonLabels_S.getInstance().START + text, Self, "integerArrayValue")
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local index:Int = 0
        #jl3
        While index < (text).Length
            Local aChar:Int = (text)[index]
            If aChar = Asc("&") Then
                If (text)[index + 1] = Asc("#") Then
                    Local endIndex:Int = JR.indexOf(text, Chr(Asc(";")), index + 1)
                    If endIndex <> -1 Then
                        Local nextCharString:String = (text)[index + 2..endIndex]
                        Self.logUtil_t.putF((CommonLabels_S.getInstance().NEXT_ + " Char String: ") + nextCharString, Self, "integerArrayValue")
                        vector.add(JInteger_S.valueOf((nextCharString)[index..(nextCharString).Length]))
                        index = (index + (nextCharString).Length) + 3
                        Continue jl3
                    End If
                End If
            End If
            vector.add(KeySingletonFactory_S.getHashtable().get(Chr(aChar)))
            index :+ 1
        Wend
        Local integerArray:JInteger[] = JInteger[](vector.toArrayType(New JInteger[vector.size()]))
        Return integerArray
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < Self.getKeyArray().Length
            hashMap_l.put(KeyboardActionScriptInputData_S.jc().KEY + String(index), JInteger_S.toString(Self.getKeyArray()[index]))
                index :+ 1
            Wend
        End If
        hashMap_l.put(KeyboardActionScriptInputData_S.jc().DELAY_BETWEEN_KEYS, JInteger_S.toString(Self.getDelayBetweenKeys()))
        hashMap_l.put(KeyboardActionScriptInputData_S.jc().PRESS, JBoolean_S.toString(Self.isPress()))
        hashMap_l.put(KeyboardActionScriptInputData_S.jc().RELEASE_, JBoolean_S.toString(Self.isRelease()))
        Self.logUtil_t.putF("HashMap: " + hashMap_l.toString(), Self, "toHashMap()")
        Return hashMap_l
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = Super.toXmlNode(document_l)
        node_l.appendChild(ModDomHelper_S.createNodeWithValueNodes(document_l, KeyboardActionScriptInputData_S.jc().NAME, Self.toHashMap()))
        Return node_l
    End Method
    

    Method process(frame:JLong)
        KeyboardInputAutomationProcessor_S.process(Self)
    End Method
    

    Method log()
        Self.logUtil_t.putF(Self.toString(), Self, "log")
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Super.toString())
        stringBuffer.append(" Text: ")
        stringBuffer.append(Self.getText())
        stringBuffer.append(" isPress: ")
        stringBuffer.appendboolean(Self.isPress())
        stringBuffer.append(" isRelease: ")
        stringBuffer.appendboolean(Self.isRelease())
        stringBuffer.append(" Between Key Delay: ")
        stringBuffer.appendint(Self.getDelayBetweenKeys())
        Return stringBuffer.toString()
    End Method
End Type

Type KeyboardActionScriptInput_S
    Global jinst:KeyboardActionScriptInput_S
    Field NAME:String

    Function jc:KeyboardActionScriptInput_S()
        If jinst = Null Then
            jinst = New KeyboardActionScriptInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "Keyboard"
    End Method
    

    Function getText:String(integerArray:JInteger[])
        Local index:Int = 0
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        #jl2
        While index < integerArray.Length
            Local nextInteger:JInteger = integerArray[index]
            If KeyUtil_S.isNormallyDisplayed(nextInteger) Then
                stringBuffer.append(KeyEvent_S.getKeyText(nextInteger))
            Else
                stringBuffer.append(("&#" + JR.str(nextInteger)) + ";")
            End If
            index :+ 1
        Wend
        Return stringBuffer.toString()
    End Function
End Type

