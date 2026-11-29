' Generated Code Do Not Modify
' package org.allbinary.gui.swing.workers
' juses SwingWorker JList ListModel

Type JListSwingWorker Extends SwingWorker
    Field jList_JListSwingWorker_t:JList
    Field listModel_JListSwingWorker_t:ListModel
    

    Method jinit_JListSwingWorker:JListSwingWorker(jList_l:JList, listModel_l:ListModel)
        Self.jinit_SwingWorker()
        Self.setJList(jList_l)
        Self.setListModel(listModel_l)
        Return Self
    End Method
    

    Method doInBackground:Object()
        Return Null
    End Method
    

    Method done()
        Self.getJList().setModel(Self.getListModel())
    End Method
    

    Method getJList:JList()
        Return Self.jList_JListSwingWorker_t
    End Method
    

    Method setJList(jList_l:JList)
        Self.jList_JListSwingWorker_t = jList_l
    End Method
    

    Method getListModel:ListModel()
        Return Self.listModel_JListSwingWorker_t
    End Method
    

    Method setListModel(listModel_l:ListModel)
        Self.listModel_JListSwingWorker_t = listModel_l
    End Method
End Type

Type JListSwingWorker_S
    Global jinst:JListSwingWorker_S

    Function jc:JListSwingWorker_S()
        If jinst = Null Then
            jinst = New JListSwingWorker_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

