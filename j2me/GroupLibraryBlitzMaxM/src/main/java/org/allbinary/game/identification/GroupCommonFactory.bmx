' Generated Code Do Not Modify
' package org.allbinary.game.identification
' juses NullUtil SmallIntegerSingletonFactory JInteger

Type GroupCommonFactory Extends JObject
    Field ID:JInteger
    Field GROUP_NAME_LABEL:String
    Field ID_LABEL:String
    Field ADDING_LABEL:String
    Field TO_LABEL:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GroupCommonFactory()
        Self.ID = SmallIntegerSingletonFactory_S.getInstance().getAt(10)
        Self.GROUP_NAME_LABEL = "Group Name: "
        Self.ID_LABEL = " Id: "
        Self.ADDING_LABEL = "Adding: "
        Self.TO_LABEL = " to: "
    End Method

    Method jinit_GroupCommonFactory:GroupCommonFactory()
        Self.jfields_GroupCommonFactory()
        Return Self
    End Method
End Type

Type GroupCommonFactory_S
    Global jinst:GroupCommonFactory_S
    Field instance:Object

    Function jc:GroupCommonFactory_S()
        If jinst = Null Then
            jinst = New GroupCommonFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GroupCommonFactory()
        If GroupCommonFactory_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            GroupCommonFactory_S.jc().instance = New GroupCommonFactory.jinit_GroupCommonFactory()
        End If
        Return GroupCommonFactory(GroupCommonFactory_S.jc().instance)
    End Function
End Type

