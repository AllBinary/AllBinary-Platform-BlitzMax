' Generated Code Do Not Modify
' package org.allbinary.game.tracking
' juses AllBinaryEventObject AllBinaryLayer TrackingEventHandler StringMaker

Type TrackingEvent Extends AllBinaryEventObject
    Field layerInterface_TrackingEvent:AllBinaryLayer

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TrackingEvent()
        Self.layerInterface_TrackingEvent = AllBinaryLayer_S.jc().NULL_ALLBINARY_LAYER
    End Method
    

    Method jinit_TrackingEvent:TrackingEvent(allBinaryLayerInterface:Object)
        Self.jinit_AllBinaryEventObject(allBinaryLayerInterface)
        Self.jfields_TrackingEvent()
        If Object(allBinaryLayerInterface) <> Object(TrackingEventHandler_S.getInstance()) Then
            Self.setLayerInterface(AllBinaryLayer(allBinaryLayerInterface))
        End If
        Return Self
    End Method
    

    Method init(anyType:Object)
        Self.setSource(anyType)
    End Method
    

    Method getLayerInterface:AllBinaryLayer()
        Return Self.layerInterface_TrackingEvent
    End Method
    

    Method setLayerInterface(layerInterface:AllBinaryLayer)
        Self.layerInterface_TrackingEvent = layerInterface
    End Method
    

    Method setLayerInterfaceForCircularStaticPool(layerInterface:AllBinaryLayer)
        Self.layerInterface_TrackingEvent = layerInterface
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("TrackingEvent: ~n")
        stringBuffer.append("LayerInterface: ")
        stringBuffer.append(Self.layerInterface_TrackingEvent.toString())
        Return stringBuffer.toString()
    End Method
End Type

Type TrackingEvent_S
    Global jinst:TrackingEvent_S

    Function jc:TrackingEvent_S()
        If jinst = Null Then
            jinst = New TrackingEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

