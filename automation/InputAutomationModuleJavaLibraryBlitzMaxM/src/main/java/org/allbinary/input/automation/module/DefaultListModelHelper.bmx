' Generated Code Do Not Modify
' package org.allbinary.input.automation.module
' juses DefaultListModel BasicArrayList BasicArrayListD Exception ListModel

Type DefaultListModelHelper Extends JObject
    Field defaultListModel_DefaultListModelHelper_t:DefaultListModel
    Field vector_DefaultListModelHelper:BasicArrayList
    

    Method jinit_DefaultListModelHelper:DefaultListModelHelper()
        Self.vector_DefaultListModelHelper = New BasicArrayListD.jinit_BasicArrayListD()
        Self.defaultListModel_DefaultListModelHelper_t = New DefaultListModel.jinit_DefaultListModel()
        Return Self
    End Method
    

    Method initDefaultModelList()
        Self.defaultListModel_DefaultListModelHelper_t = New DefaultListModel.jinit_DefaultListModel()
        Local size:Int = Self.vector_DefaultListModelHelper.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local moduleName:String = String(Self.vector_DefaultListModelHelper.get(index))
            Self.defaultListModel_DefaultListModelHelper_t.addElement(moduleName)
                index :+ 1
            Wend
        End If
    End Method
    

    Method getListModel:ListModel()
        Return ListModel(Self.defaultListModel_DefaultListModelHelper_t)
    End Method
    

    Method add(string__l:String)
        Self.vector_DefaultListModelHelper.add(string__l)
    End Method
    

    Method remove(string__l:String)
        Self.vector_DefaultListModelHelper.remove(string__l)
    End Method
End Type

Type DefaultListModelHelper_S
    Global jinst:DefaultListModelHelper_S

    Function jc:DefaultListModelHelper_S()
        If jinst = Null Then
            jinst = New DefaultListModelHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

