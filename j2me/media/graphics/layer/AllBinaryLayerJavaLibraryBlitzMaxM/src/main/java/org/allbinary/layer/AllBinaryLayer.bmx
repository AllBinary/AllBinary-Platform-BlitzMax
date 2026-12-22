' Generated Code Do Not Modify
' package org.allbinary.layer
' juses ABLayer LayerInterface StringUtil RectangleFactory ViewPositionBase ViewPositionEvent StringMaker CommonSeps JInteger TsUtil GPoint Rectangle Graphics Exception BasicGroupFactory Group OpenGLFeatureUtil PositionStrings CommonLabels

Type AllBinaryLayer Extends ABLayer Implements LayerInterface
    Field viewPositionEvent_t:ViewPositionEvent
    Field halfWidth_AllBinaryLayer:Int
    Field halfHeight_AllBinaryLayer:Int
    Field name_AllBinaryLayer:String
    Field viewPosition_AllBinaryLayer:ViewPositionBase

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AllBinaryLayer()
        Self.viewPositionEvent_t = New ViewPositionEvent.jinit_ViewPositionEvent(Self)
        Self.viewPosition_AllBinaryLayer = ViewPositionBase_S.jc().NULL_VIEW_POSITION
    End Method
    

    Method jinit_AllBinaryLayer:AllBinaryLayer(name:String, rectangle_l:Rectangle, viewPosition:ViewPositionBase)
        Self.jinit_ABLayer(rectangle_l.getWidth(), rectangle_l.getHeight())
        Self.jfields_AllBinaryLayer()
        Local localName:String = ""
        localName = New StringMaker.jinit_StringMaker().append(name).append(CommonSeps_S.getInstance().COLON).append(JInteger_S.toHexString(TsUtil_S.getInstance().hashCode(Self))).toString()
        Self.name_AllBinaryLayer = localName
        Local point:GPoint = rectangle_l.getPoint()
        Local jhaN72165:Int = point.getX(); Local jhaN72181:Int = point.getY(); Self.setPosition(jhaN72165, jhaN72181, point.getZ())
        Self.setHalfWidth((Self.getWidth() Sar 1))
        Self.setHalfHeight((Self.getHeight() Sar 1))
        Self.viewPosition_AllBinaryLayer = viewPosition
        Self.viewPosition_AllBinaryLayer.setAllbinaryLayer(Self)
        Return Self
    End Method
    

    Method setPosition(x:Int, y:Int, z:Int)
        Super.setPosition(x, y, z)
    End Method
    

    Method moveDXYZ(dx:Int, dy:Int, dz:Int)
        Super.moveDXYZ(dx, dy, dz)
    End Method
    

    Method getXP:Int()
        Return Super.getXP()
    End Method
    

    Method getYP:Int()
        Return Super.getYP()
    End Method
    

    Method getZP:Int()
        Return Super.getZP()
    End Method
    

    Method getWidth:Int()
        Return Super.getWidth()
    End Method
    

    Method getHeight:Int()
        Return Super.getHeight()
    End Method
    

    Method setVisible(visible:Int)
        Super.setVisible(visible)
    End Method
    

    Method isVisible:Int()
        Return Super.isVisible()
    End Method
    

    Method paint(graphics_l:Graphics)
        Super.paint(graphics_l)
    End Method
    

    Method onChangeEvent(layerManagerEvent:ViewPositionEvent)
    End Method
    

    Method paintThreed(graphics_l:Graphics)
    End Method
    

    Method release_()
    End Method
    

    Method getX2:Int()
        Return (Self.getXP() + Self.getWidth())
    End Method
    

    Method getY2:Int()
        Return (Self.getYP() + Self.getHeight())
    End Method
    

    Method getZ2:Int()
        Return Int((Long(Self.getZP()) + Self.getDepth()))
    End Method
    

    Method getName:String()
        Return Self.name_AllBinaryLayer
    End Method
    

    Method setHalfWidth(halfWidth:Int)
        Self.halfWidth_AllBinaryLayer = halfWidth
    End Method
    

    Method getHalfWidth:Int()
        Return Self.halfWidth_AllBinaryLayer
    End Method
    

    Method setHalfHeight(halfHeight:Int)
        Self.halfHeight_AllBinaryLayer = halfHeight
    End Method
    

    Method getHalfHeight:Int()
        Return Self.halfHeight_AllBinaryLayer
    End Method
    

    Method getHalfDepth:Int()
        Return (Int(Self.getDepth()) / 2)
    End Method
    

    Method getViewPosition:ViewPositionBase()
        Return Self.viewPosition_AllBinaryLayer
    End Method
    

    Method setViewPosition(viewPosition:ViewPositionBase)
        Self.viewPosition_AllBinaryLayer = viewPosition
    End Method
    

    Method getGroupInterface:Group[]()
        Return BasicGroupFactory_S.getInstance().NONE_ARRAY
    End Method
    

    Method implmentsTickableInterface:Int()
        Return False
    End Method
    

    Method implmentsGameInputInterface:Int()
        Return False
    End Method
    

    Method implmentsArtificialIntelligenceCompositeInterface:Int()
        Return False
    End Method
    

    Method implmentsCollidableInterface:Int()
        Return False
    End Method
    

    Method implementsThreedInterface:Int()
        Return OpenGLFeatureUtil_S.getInstance().isAnyThreed()
    End Method
    

    Method getType:Int()
        Return -1
    End Method
    

    Method getMultiPlayerType:Int()
        Return -1
    End Method
    

    Method toStringAppend(stringBuffer:StringMaker)
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        Local positionStrings_l:PositionStrings = PositionStrings_S.getInstance()
        Local commonLabels_l:CommonLabels = CommonLabels_S.getInstance()
        stringBuffer.append(Self.getName())
        stringBuffer.append(commonSeps_l.COLON)
        stringBuffer.append(AllBinaryLayer_S.jc().TYPE_)
        stringBuffer.appendint(Self.getType())
        stringBuffer.append(commonSeps_l.SPACE)
        stringBuffer.append(positionStrings_l.X_LABEL)
        stringBuffer.appendint(Self.getXP())
        stringBuffer.append(commonSeps_l.SPACE)
        stringBuffer.append(positionStrings_l.Y_LABEL)
        stringBuffer.appendint(Self.getYP())
        stringBuffer.append(commonSeps_l.SPACE)
        stringBuffer.append(positionStrings_l.Z_LABEL)
        stringBuffer.appendint(Self.getZP())
        stringBuffer.append(commonSeps_l.SPACE)
        stringBuffer.append(commonLabels_l.WIDTH_LABEL)
        stringBuffer.appendint(Self.getWidth())
        stringBuffer.append(commonSeps_l.SPACE)
        stringBuffer.append(commonLabels_l.HEIGHT_LABEL)
        stringBuffer.appendint(Self.getHeight())
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Self.toStringAppend(stringBuffer)
        Return stringBuffer.toString()
    End Method
End Type

Type AllBinaryLayer_S
    Global jinst:AllBinaryLayer_S
    Field NULL_ALLBINARY_LAYER:AllBinaryLayer
    Field TYPE_:String

    Function jc:AllBinaryLayer_S()
        If jinst = Null Then
            jinst = New AllBinaryLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_ALLBINARY_LAYER = New AllBinaryLayer.jinit_AllBinaryLayer(StringUtil_S.getInstance().EMPTY_STRING, RectangleFactory_S.jc().SINGLETON, ViewPositionBase_S.jc().NULL_VIEW_POSITION)
        Self.TYPE_ = "Type: "
    End Method
End Type

