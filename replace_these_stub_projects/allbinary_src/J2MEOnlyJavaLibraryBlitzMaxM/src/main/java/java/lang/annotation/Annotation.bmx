' Generated Code Do Not Modify
' package java.lang.annotation
' juses

Interface Annotation
    Method annotationType:String()
End Interface

Type Annotation_S
    Global jinst:Annotation_S

    Function jc:Annotation_S()
        If jinst = Null Then
            jinst = New Annotation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

