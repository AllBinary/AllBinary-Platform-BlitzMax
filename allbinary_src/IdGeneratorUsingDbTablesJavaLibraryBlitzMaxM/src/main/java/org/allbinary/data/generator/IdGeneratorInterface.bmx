' Generated Code Do Not Modify
' package org.allbinary.data.generator
' juses IOException

Interface IdGeneratorInterface
    Method getNext:String()
End Interface

Type IdGeneratorInterface_S
    Global jinst:IdGeneratorInterface_S

    Function jc:IdGeneratorInterface_S()
        If jinst = Null Then
            jinst = New IdGeneratorInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

