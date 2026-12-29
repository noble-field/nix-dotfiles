# Management server

Use the `management-server` configuration for JupyterLab, Streamlit, and
Python data analysis tools. It inherits the `ubuntu-server` configuration:

```sh
./switch-local.sh management-server
```

Start JupyterLab with `jupyter lab` and a Streamlit application with
`streamlit run app.py`. Share analysis code as Python modules and exchange
experiment results through files such as CSV or Parquet.
