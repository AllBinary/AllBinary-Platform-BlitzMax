' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses BaseCircularPool CircularIndexUtil CustomGPoint

Type GPointCircularPool Extends BaseCircularPool
    

    Method jinit_GPointCircularPool:GPointCircularPool(size:Int)
        Self.jinit_BaseCircularPool()
        Self.circularIndexUtil_t = CircularIndexUtil_S.createInstance(size)
        Self.OBJECT_ARRAY = New Object[size]
        If 1 Then
            Local index:Int = size - 1
            #jl1
            While index >= 0
            Self.OBJECT_ARRAY[index] = CustomGPoint_S.getInstance3(0, 0)
                index :- 1
            Wend
        End If
        Return Self
    End Method
End Type

Type GPointCircularPool_S
    Global jinst:GPointCircularPool_S

    Function jc:GPointCircularPool_S()
        If jinst = Null Then
            jinst = New GPointCircularPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

