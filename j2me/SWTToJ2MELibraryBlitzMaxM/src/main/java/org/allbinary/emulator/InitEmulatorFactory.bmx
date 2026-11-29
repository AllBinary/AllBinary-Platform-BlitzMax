' Generated Code Do Not Modify
' package org.allbinary.emulator
' juses

Type InitEmulatorFactory Extends JObject
    Field initEmulator_InitEmulatorFactory:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InitEmulatorFactory()
        Self.initEmulator_InitEmulatorFactory = False
    End Method

    Method jinit_InitEmulatorFactory:InitEmulatorFactory()
        Self.jfields_InitEmulatorFactory()
        Return Self
    End Method
    

    Method setInitEmulator(initEmulator:Int)
        Self.initEmulator_InitEmulatorFactory = initEmulator
    End Method
    

    Method isInitEmulator:Int()
        Return Self.initEmulator_InitEmulatorFactory
    End Method
End Type

Type InitEmulatorFactory_S
    Global jinst:InitEmulatorFactory_S
    Field instance:InitEmulatorFactory

    Function jc:InitEmulatorFactory_S()
        If jinst = Null Then
            jinst = New InitEmulatorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New InitEmulatorFactory.jinit_InitEmulatorFactory()
    End Method
    

    Function getInstance:InitEmulatorFactory()
        Return InitEmulatorFactory_S.jc().instance
    End Function
End Type

