' Generated Code Do Not Modify
' package org.allbinary.game.tracking
' juses AllBinaryLayerCircularPool

Type GenericTrackingLayerCircularStaticPool Extends AllBinaryLayerCircularPool
    

    Method jinit_GenericTrackingLayerCircularStaticPool:GenericTrackingLayerCircularStaticPool()
        Self.jinit_AllBinaryLayerCircularPool()
        Return Self
    End Method
End Type

Type GenericTrackingLayerCircularStaticPool_S
    Global jinst:GenericTrackingLayerCircularStaticPool_S
    Field SINGLETON:GenericTrackingLayerCircularStaticPool

    Function jc:GenericTrackingLayerCircularStaticPool_S()
        If jinst = Null Then
            jinst = New GenericTrackingLayerCircularStaticPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New GenericTrackingLayerCircularStaticPool.jinit_GenericTrackingLayerCircularStaticPool()
    End Method
    

    Function getInstance_a0:GenericTrackingLayerCircularStaticPool()
        Return GenericTrackingLayerCircularStaticPool_S.jc().SINGLETON
    End Function
End Type

