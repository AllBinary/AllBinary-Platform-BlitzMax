' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses CircularIndexUtil NullUtil Exception AllBinaryObjectFactoryInterface

Type BaseCircularPool Extends JObject
    Field circularIndexUtil_t:CircularIndexUtil
    Field OBJECT_ARRAY:Object[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BaseCircularPool()
        Self.circularIndexUtil_t = CircularIndexUtil_S.jc().NULL_CIRCULAR_INDEX_UTIL
        Self.OBJECT_ARRAY = NullUtil_S.getInstance().NULL_OBJECT_ARRAY
    End Method

    Method jinit_BaseCircularPool:BaseCircularPool()
        Self.jfields_BaseCircularPool()
        Return Self
    End Method
    

    Method getNextInstance:Object()
        Local anyType:Object = JR.agetO(Self.OBJECT_ARRAY, Self.circularIndexUtil_t.getIndex())
        Self.circularIndexUtil_t.next_()
        Return anyType
    End Method
    

    Method init(allBinaryObjectFactoryInterface_l:AllBinaryObjectFactoryInterface)
        Self.circularIndexUtil_t.setIndex(0)
        Local size:Int = Self.circularIndexUtil_t.getSize()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Self.OBJECT_ARRAY[index] = allBinaryObjectFactoryInterface_l.getInstance()
                index :+ 1
            Wend
        End If
    End Method
    

    Method getInstance:Object(index:Int)
        Return Self.OBJECT_ARRAY[index]
    End Method
End Type

Type BaseCircularPool_S
    Global jinst:BaseCircularPool_S

    Function jc:BaseCircularPool_S()
        If jinst = Null Then
            jinst = New BaseCircularPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

