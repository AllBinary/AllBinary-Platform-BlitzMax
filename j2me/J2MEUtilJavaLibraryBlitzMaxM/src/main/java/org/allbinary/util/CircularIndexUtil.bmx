' Generated Code Do Not Modify
' package org.allbinary.util
' juses StringMaker CommonLabels

Type CircularIndexUtil Extends JObject
    Field index_CircularIndexUtil:Int
    Field lastIndex_CircularIndexUtil:Int
    Field size_CircularIndexUtil:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CircularIndexUtil()
        Self.index_CircularIndexUtil = 0
        Self.lastIndex_CircularIndexUtil = 0
        Self.size_CircularIndexUtil = 0
    End Method
    

    Method jinit_CircularIndexUtil:CircularIndexUtil(index:Int, size:Int)
        Self.jfields_CircularIndexUtil()
        Self.setSize(size)
        Self.setIndex(index)
        Return Self
    End Method
    

    Method next_:Int()
        If Self.index_CircularIndexUtil >= Self.lastIndex_CircularIndexUtil Then
            Self.index_CircularIndexUtil = 0
        Else
            Self.index_CircularIndexUtil :+ 1
        End If
        Return Self.index_CircularIndexUtil
    End Method
    

    Method previous:Int()
        If Self.index_CircularIndexUtil < 1 Then
            Self.index_CircularIndexUtil = Self.lastIndex_CircularIndexUtil
        Else
            Self.index_CircularIndexUtil :- 1
        End If
        Return Self.index_CircularIndexUtil
    End Method
    

    Method setIndex(index:Int)
        If index > Self.lastIndex_CircularIndexUtil Then
            Return
        End If
        Self.index_CircularIndexUtil = index
    End Method
    

    Method getIndex:Int()
        Return Self.index_CircularIndexUtil
    End Method
    

    Method setSize(size:Int)
        Self.size_CircularIndexUtil = size
        Self.lastIndex_CircularIndexUtil = size - 1
        Self.index_CircularIndexUtil = 0
    End Method
    

    Method getSize:Int()
        Return Self.size_CircularIndexUtil
    End Method
    

    Method toString:String()
        Return New StringMaker.jinit_StringMaker().append(CommonLabels_S.getInstance().INDEX_LABEL).appendint(Self.index_CircularIndexUtil).append("lastIndex: ").appendint(Self.lastIndex_CircularIndexUtil).append("size: ").appendint(Self.size_CircularIndexUtil).toString()
    End Method
End Type

Type CircularIndexUtil_S
    Global jinst:CircularIndexUtil_S
    Field NULL_CIRCULAR_INDEX_UTIL:CircularIndexUtil

    Function jc:CircularIndexUtil_S()
        If jinst = Null Then
            jinst = New CircularIndexUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_CIRCULAR_INDEX_UTIL = New CircularIndexUtil.jinit_CircularIndexUtil(0, 0)
    End Method
    

    Function createInstance:CircularIndexUtil(max:Int)
        Return New CircularIndexUtil.jinit_CircularIndexUtil(0, max)
    End Function
    

    Function createInstanceAt:CircularIndexUtil(index:Int, max:Int)
        Return New CircularIndexUtil.jinit_CircularIndexUtil(index, max)
    End Function
End Type

