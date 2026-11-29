' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info.objectConfig.generator
' juses TransformInfoObjectConfigGenerator LogUtil LogConfigTypes LogConfigTypeFactory

Type BasicGenerator Extends TransformInfoObjectConfigGenerator
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicGenerator()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_BasicGenerator:BasicGenerator()
        Self.jinit_TransformInfoObjectConfigGenerator()
        Self.jfields_BasicGenerator()
        Return Self
    End Method
    

    Method process:String(input:String)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Processing", Self, Self.commonStrings_t.PROCESS)
        End If
        Return input
    End Method
End Type

Type BasicGenerator_S
    Global jinst:BasicGenerator_S

    Function jc:BasicGenerator_S()
        If jinst = Null Then
            jinst = New BasicGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

