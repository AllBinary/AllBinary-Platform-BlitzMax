' Generated Code Do Not Modify
' package org.allbinary.logic
' juses Vector

Type VectorUtil Extends JObject

    Method jinit_VectorUtil:VectorUtil()
        Return Self
    End Method
    

    Method getSize:Int(anyType:Object)
        Local vector_l:Vector = Vector(anyType)
        Return vector_l.size()
    End Method
    

    Method elementAt:Object(anyType:Object, index:Int)
        Local vector_l:Vector = Vector(anyType)
        Return vector_l.elementAt(index)
    End Method
End Type

Type VectorUtil_S
    Global jinst:VectorUtil_S
    Field instance:VectorUtil

    Function jc:VectorUtil_S()
        If jinst = Null Then
            jinst = New VectorUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New VectorUtil.jinit_VectorUtil()
    End Method
    

    Function getInstance:VectorUtil()
        Return VectorUtil_S.jc().instance
    End Function
End Type

