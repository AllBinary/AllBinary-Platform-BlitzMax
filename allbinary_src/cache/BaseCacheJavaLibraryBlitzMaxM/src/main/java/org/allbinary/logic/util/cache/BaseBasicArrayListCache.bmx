' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses BasicArrayListD BasicArrayList StringMaker

Type BaseBasicArrayListCache Extends JObject
    Field list_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BaseBasicArrayListCache()
        Self.list_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method

    Method jinit_BaseBasicArrayListCache:BaseBasicArrayListCache()
        Self.jfields_BaseBasicArrayListCache()
        Return Self
    End Method
    

    Method log:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("S: ")
        stringBuffer.appendint(Self.list_t.size())
        Return stringBuffer.toString()
    End Method
End Type

Type BaseBasicArrayListCache_S
    Global jinst:BaseBasicArrayListCache_S

    Function jc:BaseBasicArrayListCache_S()
        If jinst = Null Then
            jinst = New BaseBasicArrayListCache_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

