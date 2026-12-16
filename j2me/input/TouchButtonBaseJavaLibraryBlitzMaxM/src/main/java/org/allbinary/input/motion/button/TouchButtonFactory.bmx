' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses BasicArrayListUtil BasicArrayList Exception

Type TouchButtonFactory Extends JObject
    Field LIST_TouchButtonFactory_u4_t:BasicArrayList
    Field list_TouchButtonFactory_u0_t:BasicArrayList
    Field savedList_TouchButtonFactory:BasicArrayList
    Field saved_TouchButtonFactory:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TouchButtonFactory()
        Self.LIST_TouchButtonFactory_u4_t = BasicArrayListUtil_S.getInstance().getImmutableInstance()
        Self.list_TouchButtonFactory_u0_t = Self.LIST_TouchButtonFactory_u4_t
        Self.savedList_TouchButtonFactory = Self.LIST_TouchButtonFactory_u4_t
        Self.saved_TouchButtonFactory = False
    End Method
    

    Method jinit_TouchButtonFactory:TouchButtonFactory()
        Self.jfields_TouchButtonFactory()
        Return Self
    End Method
    

    Method defaultList()
        Self.list_TouchButtonFactory_u0_t = Self.LIST_TouchButtonFactory_u4_t
        Self.toggle(False, Self.LIST_TouchButtonFactory_u4_t)
    End Method
    

    Method toggle(save:Int, list:BasicArrayList)
        If list <> BasicArrayListUtil_S.getInstance().getImmutableInstance() Then
            Self.savedList_TouchButtonFactory = list
            If (Not Self.saved_TouchButtonFactory) Then
                Self.list_TouchButtonFactory_u0_t = Self.savedList_TouchButtonFactory
            End If
        Else
            If save Then
                If (Not Self.saved_TouchButtonFactory) Then
                    Self.saved_TouchButtonFactory = True
                    Self.savedList_TouchButtonFactory = Self.list_TouchButtonFactory_u0_t
                    Self.list_TouchButtonFactory_u0_t = Self.LIST_TouchButtonFactory_u4_t
                Else
                End If
            Else
                Self.list_TouchButtonFactory_u0_t = Self.savedList_TouchButtonFactory
                Self.saved_TouchButtonFactory = False
            End If
        End If
    End Method
    

    Method setList(list:BasicArrayList)
        If list = Null Then
            Throw New Exception.jinit_Exception("Null List")
        End If
        Self.list_TouchButtonFactory_u0_t = list
    End Method
    

    Method getList:BasicArrayList()
        Return Self.list_TouchButtonFactory_u0_t
    End Method
End Type

Type TouchButtonFactory_S
    Global jinst:TouchButtonFactory_S
    Field SINGLETON:TouchButtonFactory

    Function jc:TouchButtonFactory_S()
        If jinst = Null Then
            jinst = New TouchButtonFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New TouchButtonFactory.jinit_TouchButtonFactory()
    End Method
    

    Function getInstance:TouchButtonFactory()
        Return TouchButtonFactory_S.jc().SINGLETON
    End Function
End Type

