' Generated Code Do Not Modify
' package org.allbinary.logic.util.event
' juses BaseCircularPool CircularIndexUtil AllBinaryEventObjectFactoryInterface

Type AllBinaryEventCircularPool Extends BaseCircularPool
    

    Method jinit_AllBinaryEventCircularPool:AllBinaryEventCircularPool(max:Int)
        Self.jinit_BaseCircularPool()
        Self.OBJECT_ARRAY = New Object[max]
        Self.circularIndexUtil_t = CircularIndexUtil_S.createInstance(max)
        Return Self
    End Method
    

    Method initAllBinaryEventCircularPool(allBinaryEventObjectFactoryInterface_l:AllBinaryEventObjectFactoryInterface)
        Self.circularIndexUtil_t.setIndex(0)
        Local size:Int = Self.circularIndexUtil_t.getSize()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Self.OBJECT_ARRAY[index] = allBinaryEventObjectFactoryInterface_l.getInstance()
                index :+ 1
            Wend
        End If
    End Method
End Type

Type AllBinaryEventCircularPool_S
    Global jinst:AllBinaryEventCircularPool_S

    Function jc:AllBinaryEventCircularPool_S()
        If jinst = Null Then
            jinst = New AllBinaryEventCircularPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

