' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.crypt.jcehelper
' juses TsUtil RuntimeException DESedeKeySpec DESKeySpec CommonStrings PreLogUtil Exception KeySpec

Type KeySpecFactory Extends JObject
    Field DES:String
    Field DESEDE:String
    Field BLOWFISH:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_KeySpecFactory()
        Self.DES = "DES"
        Self.DESEDE = "DESede"
        Self.BLOWFISH = "Blowfish"
    End Method
    

    Method jinit_KeySpecFactory:KeySpecFactory()
        Self.jfields_KeySpecFactory()
        Return Self
    End Method
    

    Method getInstance:KeySpec(algorithm:String, keyData:Int[])
        Try
            Local tsUtil_l:TsUtil = TsUtil_S.getInstance()
            If tsUtil_l.compareTo(algorithm, Self.DES) = 0 Then
                Return New DESKeySpec.jinit_DESKeySpec(keyData)
            ElseIf tsUtil_l.compareTo(algorithm, Self.DESEDE) = 0 Then
                Return New DESedeKeySpec.jinit_DESedeKeySpec(keyData)
            Else
                Throw New RuntimeException.jinit_RuntimeException()
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            PreLogUtil_S.putOE(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.GET_INSTANCE, e)
            Throw New RuntimeException.jinit_RuntimeException()
        End Try
        Return Null
    End Method
End Type

Type KeySpecFactory_S
    Global jinst:KeySpecFactory_S
    Field instance:KeySpecFactory

    Function jc:KeySpecFactory_S()
        If jinst = Null Then
            jinst = New KeySpecFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New KeySpecFactory.jinit_KeySpecFactory()
    End Method
    

    Function getInstance:KeySpecFactory()
        Return KeySpecFactory_S.jc().instance
    End Function
End Type

