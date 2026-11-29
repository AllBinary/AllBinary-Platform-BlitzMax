' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info.objectConfig
' juses TransformInfoObjectConfigAndManipulatorFactoryInterface CommonStrings RuntimeException TransformInfoObjectConfigInterface AbeClientInformationInterface TransformInfoInterface AbPath Exception Document

Type TransformInfoObjectConfigAndManipulatorFactoryBase Extends JObject Implements TransformInfoObjectConfigAndManipulatorFactoryInterface
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoObjectConfigAndManipulatorFactoryBase()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method

    Method jinit_TransformInfoObjectConfigAndManipulatorFactoryBase:TransformInfoObjectConfigAndManipulatorFactoryBase()
        Self.jfields_TransformInfoObjectConfigAndManipulatorFactoryBase()
        Return Self
    End Method
    

    Method getInstance:TransformInfoObjectConfigInterface(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface, objectConfigFileAbPath:AbPath)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getInstance:TransformInfoObjectConfigInterface(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getInstance:TransformInfoObjectConfigInterface(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface, document_l:Document)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type TransformInfoObjectConfigAndManipulatorFactoryBase_S
    Global jinst:TransformInfoObjectConfigAndManipulatorFactoryBase_S

    Function jc:TransformInfoObjectConfigAndManipulatorFactoryBase_S()
        If jinst = Null Then
            jinst = New TransformInfoObjectConfigAndManipulatorFactoryBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

