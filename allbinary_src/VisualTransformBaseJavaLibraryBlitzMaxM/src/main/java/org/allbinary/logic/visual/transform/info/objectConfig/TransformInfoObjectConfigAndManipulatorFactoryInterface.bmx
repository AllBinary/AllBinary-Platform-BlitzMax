' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info.objectConfig
' juses TransformInfoObjectConfigInterface AbeClientInformationInterface TransformInfoInterface AbPath Exception Document

Interface TransformInfoObjectConfigAndManipulatorFactoryInterface
    Method getInstance:TransformInfoObjectConfigInterface(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface, objectConfigFileAbPath:AbPath)
    Method getInstance:TransformInfoObjectConfigInterface(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface)
    Method getInstance:TransformInfoObjectConfigInterface(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface, document_l:Document)
End Interface

Type TransformInfoObjectConfigAndManipulatorFactoryInterface_S
    Global jinst:TransformInfoObjectConfigAndManipulatorFactoryInterface_S

    Function jc:TransformInfoObjectConfigAndManipulatorFactoryInterface_S()
        If jinst = Null Then
            jinst = New TransformInfoObjectConfigAndManipulatorFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

