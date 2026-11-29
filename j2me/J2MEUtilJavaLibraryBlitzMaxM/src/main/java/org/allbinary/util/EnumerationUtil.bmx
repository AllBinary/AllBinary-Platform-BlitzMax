' Generated Code Do Not Modify
' package org.allbinary.util
' juses Enumeration BasicArrayListD BasicArrayList

Type EnumerationUtil Extends JObject

    Method jinit_EnumerationUtil:EnumerationUtil()
        Return Self
    End Method
    

    Method hasMoreElements:Int(enumeration_l:Enumeration)
        Return enumeration_l.hasMoreElements()
    End Method
    

    Method nextElement:Object(enumeration_l:Enumeration)
        Return enumeration_l.nextElement()
    End Method
    

    Method getAsArray:Object[](enumeration_l:Enumeration)
        Local basicArrayList_l:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        #jl1
        While Self.hasMoreElements(enumeration_l)
            basicArrayList_l.add(Self.nextElement(enumeration_l))
        Wend
        Return basicArrayList_l.toArray()
    End Method
End Type

Type EnumerationUtil_S
    Global jinst:EnumerationUtil_S
    Field instance:EnumerationUtil

    Function jc:EnumerationUtil_S()
        If jinst = Null Then
            jinst = New EnumerationUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New EnumerationUtil.jinit_EnumerationUtil()
    End Method
    

    Function getInstance:EnumerationUtil()
        Return EnumerationUtil_S.jc().instance
    End Function
End Type

