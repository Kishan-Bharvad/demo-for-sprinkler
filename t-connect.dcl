
// t_connect_dialog : dialog {
//     label = "T-Connect Options";
//     : column {
//         : row {
//             : text {
//                 label = "Select Layer:";
//             }
//             : popup_list {
//                 key = "layer_list";
//                 width = 30;
//             }
//         }
//         : row {
//             : button {
//                 label = "Multiple Columns";
//                 key = "multiple_columns";
//             }
//             : button {
//                 label = "Single Column/Row";
//                 key = "single-col-row";
//             }
//             : button {
//                 label = "Single Column/Row with decreasing order";
//                 key = "single_col-row_decrease";
//             }
//             : button {
//                 label = "Column Wise";
//                 key = "column_wise";
//             }
//         }
//         : row {
//             : button {
//                 label = "Reset";
//                 key = "reset_button";
//             }
//             : button {
//                 label = "Help";
//                 key = "help_button";
//             }
//             : button {
//                 label = "Close";
//                 key = "close_button";
//                 is_cancel = true;
//             }
//         }
        
//     }
// }











t_connect_dialog : dialog {
    label = "T-Connect Options";

    : column {
        // Row for selecting the layer
        : row {
            : text {
                label = "Select Layer:";
            }
            : popup_list {
                key = "layer_list";
                width = 30;
            }
        }

        // Row for different button options
        : row {
            : button {
                label = "Multiple Columns";
                key = "multiple_columns";
            }
            : button {
                label = "Single Column/Row";
                key = "single-col-row";
            }
            : button {
                label = "Single Column/Row (Desc)";
                key = "single_col-row_decrease";
            }
            : button {
                label = "Column Wise";
                key = "column_wise";
            }
        }

        // Row for Reset, Help, and Close buttons
        : row {
            : button {
                label = "Reset";
                key = "reset_button";
            }
            : button {
                label = "Help";
                key = "help_button";
            }
            : button {
                label = "Close";
                key = "close_button";
                is_cancel = true;
            }
        }
    }
}