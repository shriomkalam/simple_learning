class Constants {
  static const BASE_URL = "http://3.110.219.9:8000";
  static const LOGIN = "/web/user/login";
  static const REGISTER = "/web/user/register";
  static const GET_ALL_CATEGORIES = "/web/category";
  static const CREATE_SUB_CATEGORIES = "/web/category/create";
  static const UPDATE_SUB_CATEGORIES = "/web/category/update";
  static const CREATE_CATEGORIES = "/web/category/create";
  static const GET_SUB_CATEGORIES = "/web/category/?rootId=";
  static const ADD_QUICKADD = "/web/resource/quickAdd";
  static const GET_QUICKADD = "/web/resource/quickAdd";
  static const GET_SEARCHLIST = "/web/category/search/";

  static const API_HEADER = {'Content-Type': 'application/json'};
}
