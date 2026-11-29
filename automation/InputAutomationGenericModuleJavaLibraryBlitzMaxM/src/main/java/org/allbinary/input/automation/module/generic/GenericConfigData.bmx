' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic
' juses

Type GenericConfigData Extends JObject
    

    Method jinit_GenericConfigData:GenericConfigData()
        Return Self
    End Method
End Type

Type GenericConfigData_S
    Global jinst:GenericConfigData_S
    Field RELATIVE_PATH:String
    Field CONFIG_PATH:String
    Field MODULE_RELATIVE_PATH:String
    Field GAME_MODULE_RELATIVE_PATH:String
    Field MMO_GAME_MODULE_RELATIVE_PATH:String
    Field FREE_MMO_GAME_MODULE_RELATIVE_PATH:String

    Function jc:GenericConfigData_S()
        If jinst = Null Then
            jinst = New GenericConfigData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.RELATIVE_PATH = "./"
        Self.CONFIG_PATH = "modules/configs/"
        Self.MODULE_RELATIVE_PATH = (GenericConfigData_S.jc().RELATIVE_PATH + GenericConfigData_S.jc().CONFIG_PATH) + "allbinary/input/automation/module/"
        Self.GAME_MODULE_RELATIVE_PATH = GenericConfigData_S.jc().MODULE_RELATIVE_PATH + "game/"
        Self.MMO_GAME_MODULE_RELATIVE_PATH = GenericConfigData_S.jc().GAME_MODULE_RELATIVE_PATH + "mmog/"
        Self.FREE_MMO_GAME_MODULE_RELATIVE_PATH = "free/"
    End Method
End Type

