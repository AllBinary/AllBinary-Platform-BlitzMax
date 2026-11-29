' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info.objectConfig.generator
' juses TransformInfoObjectConfigGenerator TransformInfoInterface Exception

Interface TransformInfoObjectConfigGeneratorFactoryInterface
    Method getInstance:TransformInfoObjectConfigGenerator(transformInfoInterface_l:TransformInfoInterface)
End Interface

Type TransformInfoObjectConfigGeneratorFactoryInterface_S
    Global jinst:TransformInfoObjectConfigGeneratorFactoryInterface_S

    Function jc:TransformInfoObjectConfigGeneratorFactoryInterface_S()
        If jinst = Null Then
            jinst = New TransformInfoObjectConfigGeneratorFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

