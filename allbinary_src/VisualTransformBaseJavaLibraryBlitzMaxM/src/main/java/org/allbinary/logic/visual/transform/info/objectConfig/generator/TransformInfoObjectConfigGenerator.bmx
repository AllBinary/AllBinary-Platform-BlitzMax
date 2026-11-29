' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info.objectConfig.generator
' juses TransformInfoObjectConfigGeneratorInterface CommonStrings RuntimeException Exception

Type TransformInfoObjectConfigGenerator Extends JObject Implements TransformInfoObjectConfigGeneratorInterface
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoObjectConfigGenerator()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method

    Method jinit_TransformInfoObjectConfigGenerator:TransformInfoObjectConfigGenerator()
        Self.jfields_TransformInfoObjectConfigGenerator()
        Return Self
    End Method
    

    Method process:String(input:String)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type TransformInfoObjectConfigGenerator_S
    Global jinst:TransformInfoObjectConfigGenerator_S

    Function jc:TransformInfoObjectConfigGenerator_S()
        If jinst = Null Then
            jinst = New TransformInfoObjectConfigGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

