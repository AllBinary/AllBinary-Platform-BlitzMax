' Generated Code Do Not Modify
' package org.allbinary.game.combat.destroy.event
' juses AllBinaryEventObject NullGameCanvas AllBinaryGameCanvas AllBinaryLayer DestroyedEventHandler StringMaker StringUtil

Type DestroyedEvent Extends AllBinaryEventObject
    Field allBinaryGameCanvas_DestroyedEvent_t:AllBinaryGameCanvas
    Field allBinaryLayerInterface_DestroyedEvent:AllBinaryLayer

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DestroyedEvent()
        Self.allBinaryGameCanvas_DestroyedEvent_t = NullGameCanvas_S.getInstance()
        Self.allBinaryLayerInterface_DestroyedEvent = AllBinaryLayer_S.jc().NULL_ALLBINARY_LAYER
    End Method
    

    Method jinit_DestroyedEvent:DestroyedEvent(combatGameCanvas:AllBinaryGameCanvas)
        Self.jinit_AllBinaryEventObject(DestroyedEventHandler_S.getInstance())
        Self.jfields_DestroyedEvent()
        Self.setAllBinaryGameCanvas(combatGameCanvas)
        Return Self
    End Method
    

    Method getAllBinaryGameCanvas:AllBinaryGameCanvas()
        Return Self.allBinaryGameCanvas_DestroyedEvent_t
    End Method
    

    Method getLayerInterface:AllBinaryLayer()
        Return Self.allBinaryLayerInterface_DestroyedEvent
    End Method
    

    Method setAllBinaryGameCanvas(allBinaryGameCanvas_l:AllBinaryGameCanvas)
        Self.allBinaryGameCanvas_DestroyedEvent_t = allBinaryGameCanvas_l
    End Method
    

    Method setLayerInterfaceForCircularStaticPool(allBinaryLayerInterface:AllBinaryLayer)
        Self.allBinaryLayerInterface_DestroyedEvent = allBinaryLayerInterface
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("DestroyedEvent: ~n")
        stringBuffer.append("AllBinaryLayerInterface: ")
        stringBuffer.append(Self.allBinaryLayerInterface_DestroyedEvent.toString())
        stringBuffer.append("~nAllBinaryGameCanvas: ")
        stringBuffer.append(StringUtil_S.getInstance().toString(Self.getAllBinaryGameCanvas()))
        Return stringBuffer.toString()
    End Method
End Type

Type DestroyedEvent_S
    Global jinst:DestroyedEvent_S

    Function jc:DestroyedEvent_S()
        If jinst = Null Then
            jinst = New DestroyedEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

