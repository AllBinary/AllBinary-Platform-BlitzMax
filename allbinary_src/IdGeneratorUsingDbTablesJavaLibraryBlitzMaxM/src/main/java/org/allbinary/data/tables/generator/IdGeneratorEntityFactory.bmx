' Generated Code Do Not Modify
' package org.allbinary.data.tables.generator
' juses IdGeneratorEntity IdGeneratorEntityInterface LogUtil CommonStrings Exception

Type IdGeneratorEntityFactory Extends JObject
    

    Method jinit_IdGeneratorEntityFactory:IdGeneratorEntityFactory()
        Return Self
    End Method
End Type

Type IdGeneratorEntityFactory_S
    Global jinst:IdGeneratorEntityFactory_S

    Function jc:IdGeneratorEntityFactory_S()
        If jinst = Null Then
            jinst = New IdGeneratorEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:IdGeneratorEntityInterface()
        Try
            Return IdGeneratorEntityInterface(New IdGeneratorEntity.jinit_IdGeneratorEntity())
        Catch e:Exception
            Local logUtil_l:LogUtil = LogUtil_S.getInstance()
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            logUtil_l.put(commonStrings_l.EXCEPTION, "ServerLicenseRequestEntityFactory", commonStrings_l.GET_INSTANCE, e)
            Return Null
        End Try
        Return Null
    End Function
End Type

