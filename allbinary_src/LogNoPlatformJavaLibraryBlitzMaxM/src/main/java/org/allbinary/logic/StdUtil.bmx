' Generated Code Do Not Modify
' package org.allbinary.logic
' juses ABVector ABHashtable ABHashMap ABStack

Type StdUtil Extends JObject
    Field EMPTY_VECTOR:ABVector
    Field NULL_TABLE:ABHashtable
    Field NULL_MAP:ABHashMap

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StdUtil()
        Self.EMPTY_VECTOR = Self.createVector()
        Self.NULL_TABLE = Self.createHashtable()
        Self.NULL_MAP = Self.createHashMap()
    End Method

    Method jinit_StdUtil:StdUtil()
        Self.jfields_StdUtil()
        Return Self
    End Method
    

    Method createStack:ABStack()
        Return New ABStack.jinit_ABStack()
    End Method
    

    Method createVector:ABVector()
        Return New ABVector.jinit_ABVector()
    End Method
    

    Method createHashtable:ABHashtable()
        Return New ABHashtable.jinit_ABHashtable()
    End Method
    

    Method createHashMap:ABHashMap()
        Return New ABHashMap.jinit_ABHashMap()
    End Method
End Type

Type StdUtil_S
    Global jinst:StdUtil_S
    Field instance:StdUtil

    Function jc:StdUtil_S()
        If jinst = Null Then
            jinst = New StdUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StdUtil.jinit_StdUtil()
    End Method
    

    Function getInstance:StdUtil()
        Return StdUtil_S.jc().instance
    End Function
End Type

