' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses AllBinaryLayer ViewPositionEventListenerInterface OpenGLSurfaceChangedInterface CommonStrings BasicColorSetUtil BasicColorFactory BasicColor SWTUtil SWTBlackPaintable NullPaintable Paintable BasicArrayListD BasicArrayList Rectangle ViewPositionBase Exception GL AllBinaryLayerManager ForcedLogUtil EventStrings AllBinaryEventObject GameLayerUtil ViewPositionEvent Graphics

Type AllBinaryGameLayer Extends AllBinaryLayer Implements ViewPositionEventListenerInterface, OpenGLSurfaceChangedInterface
    Field commonStrings_t:CommonStrings
    Field basicSetColorUtil:BasicColorSetUtil
    Field RED:BasicColor
    Field paintable_AllBinaryGameLayer_t:Paintable
    Field gameKeyEventList_AllBinaryGameLayer:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AllBinaryGameLayer()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.basicSetColorUtil = BasicColorSetUtil_S.getInstance()
        Self.RED = BasicColorFactory_S.getInstance().RED
        Self.paintable_AllBinaryGameLayer_t = AllBinaryGameLayer_S.createPaintable()
        Self.gameKeyEventList_AllBinaryGameLayer = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_AllBinaryGameLayer:AllBinaryGameLayer(name:String, layerInfo:Rectangle, viewPosition:ViewPositionBase)
        Self.jinit_AllBinaryLayer(name, layerInfo, viewPosition)
        Self.jfields_AllBinaryGameLayer()
        Return Self
    End Method
    

    Method set(gl_l:GL)
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method move_a0()
    End Method
    

    Method getGameKeyEventList:BasicArrayList()
        Return Self.gameKeyEventList_AllBinaryGameLayer
    End Method
    

    Method processInput(allBinaryLayerManager_l:AllBinaryLayerManager)
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method processTick(allBinaryLayerManager_l:AllBinaryLayerManager)
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onViewPositionChangeEvent()
        Self.onChangeEvent(Self.viewPositionEvent_t)
    End Method
    

    Method onChangeEvent(layerManagerEvent:ViewPositionEvent)
        If GameLayerUtil_S.isOnScreen(Self) Then
            Self.setVisible(True)
        Else
            Self.setVisible(False)
        End If
    End Method
    

    Method paintFirst(graphics_l:Graphics)
        Self.paintable_AllBinaryGameLayer_t.paint(graphics_l)
    End Method
    

    Method paintDebug(graphics_l:Graphics)
        Local viewPosition:ViewPositionBase = Self.getViewPosition()
        Local viewX:Int = viewPosition.getX()
        Local viewY:Int = viewPosition.getY()
        Self.basicSetColorUtil.setBasicColorP(graphics_l, Self.RED)
        Local jhaN73315:Int = Self.getWidth(); graphics_l.drawRect(viewX, viewY, jhaN73315, Self.getHeight())
    End Method
    

    Method setWidth(width:Int)
        Super.setLayerWidth(width)
        Self.setHalfWidth(width Sar 1)
    End Method
    

    Method setHeight(height:Int)
        Super.setLayerHeight(height)
        Self.setHalfHeight(height Sar 1)
    End Method
End Type

Type AllBinaryGameLayer_S
    Global jinst:AllBinaryGameLayer_S

    Function jc:AllBinaryGameLayer_S()
        If jinst = Null Then
            jinst = New AllBinaryGameLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createPaintable:Paintable()
        If SWTUtil_S.jc().isSWT Then
            Return New SWTBlackPaintable.jinit_SWTBlackPaintable()
        End If
        Return NullPaintable_S.getInstance()
    End Function
End Type

