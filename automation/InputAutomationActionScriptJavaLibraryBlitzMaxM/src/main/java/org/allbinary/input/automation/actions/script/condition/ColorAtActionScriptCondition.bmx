' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition
' juses BasicProfileActionScriptCondition ColorAtActionScriptConditionInterface LogUtil ColorAtActionScriptConditionJPanel Point ColorRange ColorRangeInterface DomSearchHelper ColorAtActionScriptConditionData Node Exception NodeList DomNodeHelper JInteger StdUtil HashMap ModDomHelper Document CapturedBufferedImagesCacheSingleton AutomaticCacheInterface JLong BufferedImageFrameCacheable BufferedImage ColorCacheFactory ColorCacheable Color StringMaker CommonSeps

Type ColorAtActionScriptCondition Extends BasicProfileActionScriptCondition Implements ColorAtActionScriptConditionInterface
    ' logUtil is the field of BasicProfileActionScriptCondition
    Field colorAtActionScriptConditionJPanel_ColorAtActionScriptCondition_t:ColorAtActionScriptConditionJPanel
    Field point_ColorAtActionScriptCondition_t:Point
    Field colorRangeInterface_ColorAtActionScriptCondition_t:ColorRangeInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ColorAtActionScriptCondition()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.colorRangeInterface_ColorAtActionScriptCondition_t = jcast_ColorAtActionScriptCondition_colorrangeinterface(New ColorRange.jinit_ColorRange())
    End Method
    

    Method jinit_ColorAtActionScriptCondition:ColorAtActionScriptCondition(node_l:Node)
        Self.jinit_BasicProfileActionScriptCondition(ColorAtActionScriptCondition_S.jc().NAME, node_l)
        Self.jfields_ColorAtActionScriptCondition()
        Self.point_ColorAtActionScriptCondition_t = New Point.jinit_Point(0, 0)
        Local actionNode:Node = DomSearchHelper_S.getNode(ColorAtActionScriptConditionData_S.jc().NAME, node_l.getChildNodes())
        If actionNode <> Null Then
            Local nodeList_l:NodeList = actionNode.getChildNodes()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < nodeList_l.getLength()
                Local childNode:Node = nodeList_l.item(index)
                If childNode.getNodeName().compareTo(ColorAtActionScriptConditionData_S.jc().LOCATION_X) = 0 Then
                    Local locationX:String = DomNodeHelper_S.getTextNodeValue(childNode)
                    Self.point_ColorAtActionScriptCondition_t.x = JInteger_S.valueOf(locationX)
                ElseIf childNode.getNodeName().compareTo(ColorAtActionScriptConditionData_S.jc().LOCATION_Y) = 0 Then
                    Local locationY:String = DomNodeHelper_S.getTextNodeValue(childNode)
                    Self.point_ColorAtActionScriptCondition_t.y = JInteger_S.valueOf(locationY)
                ElseIf childNode.getNodeName().compareTo(ColorAtActionScriptConditionData_S.jc().MIN_RED) = 0 Then
                    Local string__l:String = DomNodeHelper_S.getTextNodeValue(childNode)
                    Self.getColorRangeInterface().setMinRed(JInteger_S.valueOf(string__l))
                ElseIf childNode.getNodeName().compareTo(ColorAtActionScriptConditionData_S.jc().MAX_RED) = 0 Then
                    Local string__l:String = DomNodeHelper_S.getTextNodeValue(childNode)
                    Self.getColorRangeInterface().setMaxRed(JInteger_S.valueOf(string__l))
                ElseIf childNode.getNodeName().compareTo(ColorAtActionScriptConditionData_S.jc().MIN_GREEN) = 0 Then
                    Local string__l:String = DomNodeHelper_S.getTextNodeValue(childNode)
                    Self.getColorRangeInterface().setMinGreen(JInteger_S.valueOf(string__l))
                ElseIf childNode.getNodeName().compareTo(ColorAtActionScriptConditionData_S.jc().MAX_GREEN) = 0 Then
                    Local string__l:String = DomNodeHelper_S.getTextNodeValue(childNode)
                    Self.getColorRangeInterface().setMaxGreen(JInteger_S.valueOf(string__l))
                ElseIf childNode.getNodeName().compareTo(ColorAtActionScriptConditionData_S.jc().MIN_BLUE) = 0 Then
                    Local string__l:String = DomNodeHelper_S.getTextNodeValue(childNode)
                    Self.getColorRangeInterface().setMinBlue(JInteger_S.valueOf(string__l))
                ElseIf childNode.getNodeName().compareTo(ColorAtActionScriptConditionData_S.jc().MAX_BLUE) = 0 Then
                    Local string__l:String = DomNodeHelper_S.getTextNodeValue(childNode)
                    Self.getColorRangeInterface().setMaxBlue(JInteger_S.valueOf(string__l))
                End If
                    index :+ 1
                Wend
            End If
        Else
            Throw New Exception.jinit_Exception("Color At Action Script Condition Node Null")
        End If
        Self.init()
        Return Self
    End Method
    

    Method jinit_ColorAtActionScriptCondition:ColorAtActionScriptCondition()
        Self.jinit_BasicProfileActionScriptCondition(ColorAtActionScriptCondition_S.jc().NAME)
        Self.jfields_ColorAtActionScriptCondition()
        Self.point_ColorAtActionScriptCondition_t = New Point.jinit_Point(0, 0)
        Self.init()
        Return Self
    End Method
    

    Method init()
        Self.colorAtActionScriptConditionJPanel_ColorAtActionScriptCondition_t = New ColorAtActionScriptConditionJPanel.jinit_ColorAtActionScriptConditionJPanel(Self)
    End Method
    

    Method getPoint:Point()
        Return Self.point_ColorAtActionScriptCondition_t
    End Method
    

    Method setPoint(point_l:Point)
        Self.point_ColorAtActionScriptCondition_t = point_l
    End Method
    

    Method showDialog()
        Self.colorAtActionScriptConditionJPanel_ColorAtActionScriptCondition_t.getColorAtActionJDialog().setVisible(True)
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(ColorAtActionScriptConditionData_S.jc().LOCATION_X, JInteger_S.toString(Self.getPoint().x))
        hashMap_l.put(ColorAtActionScriptConditionData_S.jc().LOCATION_Y, JInteger_S.toString(Self.getPoint().y))
        hashMap_l.put(ColorAtActionScriptConditionData_S.jc().MIN_RED, JInteger_S.toString(Self.getColorRangeInterface().getMinRed()))
        hashMap_l.put(ColorAtActionScriptConditionData_S.jc().MAX_RED, JInteger_S.toString(Self.getColorRangeInterface().getMaxRed()))
        hashMap_l.put(ColorAtActionScriptConditionData_S.jc().MIN_GREEN, JInteger_S.toString(Self.getColorRangeInterface().getMinGreen()))
        hashMap_l.put(ColorAtActionScriptConditionData_S.jc().MAX_GREEN, JInteger_S.toString(Self.getColorRangeInterface().getMaxGreen()))
        hashMap_l.put(ColorAtActionScriptConditionData_S.jc().MIN_BLUE, JInteger_S.toString(Self.getColorRangeInterface().getMinBlue()))
        hashMap_l.put(ColorAtActionScriptConditionData_S.jc().MAX_BLUE, JInteger_S.toString(Self.getColorRangeInterface().getMaxBlue()))
        Self.logUtil_t.putF("HashMap: " + hashMap_l.toString(), Self, "toHashMap()")
        Return hashMap_l
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = Super.toXmlNode(document_l)
        node_l.appendChild(ModDomHelper_S.createNodeWithValueNodes(document_l, ColorAtActionScriptConditionData_S.jc().NAME, Self.toHashMap()))
        Return node_l
    End Method
    

    Method shouldProcess:Int(frame:Long)
        Local capturedBufferedImageCacheable:BufferedImageFrameCacheable = BufferedImageFrameCacheable((AutomaticCacheInterface(CapturedBufferedImagesCacheSingleton_S.getInstance())).get(JLong_S.valueOf(frame)))
        Local bufferedImage_l:BufferedImage = capturedBufferedImageCacheable.getBufferedImage()
        Local automaticCacheInterface_l:AutomaticCacheInterface = ColorCacheFactory_S.getInstance()
        Local colorInteger:JInteger = JInteger_S.valueOf(bufferedImage_l.getRGB(Self.getPoint().x, Self.getPoint().y))
        Local colorCacheable_l:ColorCacheable = ColorCacheable(automaticCacheInterface_l.get(colorInteger))
        Local color_l:Color = colorCacheable_l.getColor()
        If Self.colorRangeInterface_ColorAtActionScriptCondition_t.isInRange(color_l) Then
            Return Super.shouldProcess(frame)
        End If
        Return False
    End Method
    

    Method log()
        Local message:String = New StringMaker.jinit_StringMaker().append("getPoint(): ").append(Self.getPoint().toString()).append(CommonSeps_S.getInstance().NEW_LINE).append(Self.getColorRangeInterface().toString()).toString()
        Self.logUtil_t.putF(message, Self, "log")
    End Method
    

    Method getColorRangeInterface:ColorRangeInterface()
        Return Self.colorRangeInterface_ColorAtActionScriptCondition_t
    End Method
    

    Method setColorRangeInterface(colorRangeInterface_l:ColorRangeInterface)
        Self.colorRangeInterface_ColorAtActionScriptCondition_t = colorRangeInterface_l
    End Method
End Type

Type ColorAtActionScriptCondition_S
    Global jinst:ColorAtActionScriptCondition_S
    Field NAME:String

    Function jc:ColorAtActionScriptCondition_S()
        If jinst = Null Then
            jinst = New ColorAtActionScriptCondition_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "If Color At"
    End Method
End Type

Function jcast_ColorAtActionScriptCondition_colorrangeinterface:ColorRangeInterface(o:Object)
    Return ColorRangeInterface(o)
End Function

