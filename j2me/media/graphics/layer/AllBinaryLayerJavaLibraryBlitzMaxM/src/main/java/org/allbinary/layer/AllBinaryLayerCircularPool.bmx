' Generated Code Do Not Modify
' package org.allbinary.layer
' juses BaseCircularPool CircularIndexUtil AllBinaryLayerFactoryInterface Exception

Type AllBinaryLayerCircularPool Extends BaseCircularPool
    

    Method jinit_AllBinaryLayerCircularPool:AllBinaryLayerCircularPool()
        Self.jinit_BaseCircularPool()
        Return Self
    End Method
    

    Method initAllBinaryLayerCircularPool(allbinaryLayerFactoryInterface_l:AllBinaryLayerFactoryInterface, total:Int)
        Self.circularIndexUtil_t = CircularIndexUtil_S.createInstance(total)
        Self.OBJECT_ARRAY = New Object[total]
        If 1 Then
            Local localIndex:Int = 0
            #jl1
            While localIndex < total
            Self.OBJECT_ARRAY[localIndex] = allbinaryLayerFactoryInterface_l.getInstance()
                localIndex :+ 1
            Wend
        End If
    End Method
End Type

Type AllBinaryLayerCircularPool_S
    Global jinst:AllBinaryLayerCircularPool_S

    Function jc:AllBinaryLayerCircularPool_S()
        If jinst = Null Then
            jinst = New AllBinaryLayerCircularPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

