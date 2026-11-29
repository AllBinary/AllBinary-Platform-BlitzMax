' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.actions.script.condition.processors.output
' juses BasicProfileActionScriptOutput ImageActionScriptOutputInterface LogUtil ImageTypes ImageActionScriptOutputJPanel DomSearchHelper ImageActionScriptOutputData Node Exception NodeList DomNodeHelper JBoolean StdUtil HashMap ModDomHelper Document ImageActionScriptOutputProcessor JLong StringMaker

Type ImageActionScriptOutput Extends BasicProfileActionScriptOutput Implements ImageActionScriptOutputInterface
    ' logUtil is the field of ProfileActionScriptItem
    Field saved_ImageActionScriptOutput:Int
    Field display_ImageActionScriptOutput:Int
    Field imageTypes_ImageActionScriptOutput_t:ImageTypes
    Field actionScriptOutputJPanel_ImageActionScriptOutput:ImageActionScriptOutputJPanel

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageActionScriptOutput()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.saved_ImageActionScriptOutput = False
        Self.display_ImageActionScriptOutput = False
    End Method
    

    Method jinit_ImageActionScriptOutput:ImageActionScriptOutput(node_l:Node)
        Self.jinit_BasicProfileActionScriptOutput(ImageActionScriptOutput_S.jc().NAME, node_l)
        Self.jfields_ImageActionScriptOutput()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        Local actionNode:Node = DomSearchHelper_S.getNode(ImageActionScriptOutputData_S.jc().NAME, node_l.getChildNodes())
        If actionNode <> Null Then
            Local nodeList_l:NodeList = actionNode.getChildNodes()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < nodeList_l.getLength()
                Local childNode:Node = nodeList_l.item(index)
                If childNode.getNodeName().compareTo(ImageActionScriptOutputData_S.jc().SAVE) = 0 Then
                    Local booleanString:String = DomNodeHelper_S.getTextNodeValue(childNode)
                    Self.setSaved(New JBoolean.jinit_JBoolean(booleanString).booleanValue())
                ElseIf childNode.getNodeName().compareTo(ImageActionScriptOutputData_S.jc().DISPLAY) = 0 Then
                    Local booleanString:String = DomNodeHelper_S.getTextNodeValue(childNode)
                    Self.setSaved(New JBoolean.jinit_JBoolean(booleanString).booleanValue())
                ElseIf childNode.getNodeName().compareTo(ImageActionScriptOutputData_S.jc().TYPES) = 0 Then
                    Self.setImageTypes(New ImageTypes.jinit_ImageTypes(childNode))
                Else
                    Throw New Exception.jinit_Exception("Action Script Output Unknown Node")
                End If
                    index :+ 1
                Wend
            End If
        Else
            Throw New Exception.jinit_Exception("Action Script Output Node Null")
        End If
        Self.setAllowsChildren(False)
        Self.actionScriptOutputJPanel_ImageActionScriptOutput = New ImageActionScriptOutputJPanel.jinit_ImageActionScriptOutputJPanel(Self)
        Return Self
    End Method
    

    Method jinit_ImageActionScriptOutput:ImageActionScriptOutput()
        Self.jinit_BasicProfileActionScriptOutput(ImageActionScriptOutput_S.jc().NAME)
        Self.jfields_ImageActionScriptOutput()
        Self.setImageTypes(New ImageTypes.jinit_ImageTypes())
        Self.setAllowsChildren(False)
        Self.actionScriptOutputJPanel_ImageActionScriptOutput = New ImageActionScriptOutputJPanel.jinit_ImageActionScriptOutputJPanel(Self)
        Return Self
    End Method
    

    Method getActionScriptOutputJPanel:ImageActionScriptOutputJPanel()
        Return Self.actionScriptOutputJPanel_ImageActionScriptOutput
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(ImageActionScriptOutputData_S.jc().DISPLAY, JBoolean_S.toString(Self.isDisplay()))
        hashMap_l.put(ImageActionScriptOutputData_S.jc().SAVE, JBoolean_S.toString(Self.isSaved()))
        Self.logUtil_t.putF("HashMap: " + hashMap_l.toString(), Self, "toHashMap()")
        Return hashMap_l
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = Super.toXmlNode(document_l)
        Local newNode:Node = ModDomHelper_S.createNodeWithValueNodes(document_l, ImageActionScriptOutputData_S.jc().NAME, Self.toHashMap())
        newNode.appendChild(Self.getImageTypes().toXmlNode(document_l))
        node_l.appendChild(newNode)
        Return node_l
    End Method
    

    Method process(frame:JLong)
        ImageActionScriptOutputProcessor_S.process(Self, frame)
    End Method
    

    Method showDialog()
        Self.actionScriptOutputJPanel_ImageActionScriptOutput.getCapturedImageActionJDialog().setVisible(True)
    End Method
    

    Method isSaved:Int()
        Return Self.saved_ImageActionScriptOutput
    End Method
    

    Method setSaved(saved:Int)
        Self.saved_ImageActionScriptOutput = saved
    End Method
    

    Method isDisplay:Int()
        Return Self.display_ImageActionScriptOutput
    End Method
    

    Method setDisplay(display:Int)
        Self.display_ImageActionScriptOutput = display
    End Method
    

    Method future_toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(" Is Save: ")
        stringBuffer.appendboolean(Self.isSaved())
        stringBuffer.append(" Is Display: ")
        stringBuffer.appendboolean(Self.isDisplay())
        stringBuffer.append(" ")
        stringBuffer.append(Self.getImageTypes().toString())
        Return stringBuffer.toString()
    End Method
    

    Method log()
        Self.logUtil_t.putF(Self.future_toString(), Self, "log")
    End Method
    

    Method getImageTypes:ImageTypes()
        Return Self.imageTypes_ImageActionScriptOutput_t
    End Method
    

    Method setImageTypes(imageTypes_l:ImageTypes)
        Self.imageTypes_ImageActionScriptOutput_t = imageTypes_l
    End Method
End Type

Type ImageActionScriptOutput_S
    Global jinst:ImageActionScriptOutput_S
    Field NAME:String

    Function jc:ImageActionScriptOutput_S()
        If jinst = Null Then
            jinst = New ImageActionScriptOutput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "Captures"
    End Method
End Type

